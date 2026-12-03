using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using Proyecto_Reparaciones.CapaDatos;

namespace Proyecto_Reparaciones.Capa_Logica
{
    public class Login_Logica
    {
        private const int Iteraciones = 600000;

        private static string GenerarHash(string contrasena)
        {
            byte[] salt = new byte[16];

            using (var rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(
                contrasena, salt, Iteraciones,
                HashAlgorithmName.SHA256))
            {
                byte[] hash = pbkdf2.GetBytes(32);

                return Convert.ToBase64String(salt) + ":" +
                       Convert.ToBase64String(hash);
            }
        }

        private static bool VerificarContrasena(
            string contrasena, string hashGuardado)
        {
            string[] partes = hashGuardado.Split(':');

            if (partes.Length != 2)
                return false;

            byte[] salt = Convert.FromBase64String(partes[0]);
            byte[] hashOriginal = Convert.FromBase64String(partes[1]);

            using (var pbkdf2 = new Rfc2898DeriveBytes(
                contrasena, salt, Iteraciones,
                HashAlgorithmName.SHA256))
            {
                byte[] hashNuevo = pbkdf2.GetBytes(32);

                if (hashOriginal.Length != hashNuevo.Length)
                    return false;

                int diferencia = 0;

                for (int i = 0; i < hashOriginal.Length; i++)
                {
                    diferencia |= hashOriginal[i] ^ hashNuevo[i];
                }

                return diferencia == 0;
            }
        }

        public static int RegistrarCuenta(
            string nombreUsuario, string contrasena)
        {
            if (string.IsNullOrWhiteSpace(nombreUsuario) ||
                nombreUsuario.Length > 50 ||
                string.IsNullOrWhiteSpace(contrasena))
            {
                return 0;
            }

            string hash = GenerarHash(contrasena);

            using (SqlConnection Conn = DBconn.obtenerConexion())
            {
                using (SqlCommand cmd = new SqlCommand(
                    "sp_InsertarCuentaAcceso", Conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add(
                        "@NombreUsuario", SqlDbType.VarChar, 50
                    ).Value = nombreUsuario;

                    cmd.Parameters.Add(
                        "@ContrasenaHash", SqlDbType.VarChar, 255
                    ).Value = hash;

                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static bool ValidarCredenciales(
            string nombreUsuario, string contrasena)
        {
            if (string.IsNullOrWhiteSpace(nombreUsuario) ||
                nombreUsuario.Length > 50 ||
                string.IsNullOrWhiteSpace(contrasena))
            {
                return false;
            }

            cls_cuenta_acceso cuenta = null;

            using (SqlConnection Conn = DBconn.obtenerConexion())
            {
                using (SqlCommand cmd = new SqlCommand(
                    "sp_ConsultarCuentaAcceso", Conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add(
                        "@NombreUsuario", SqlDbType.VarChar, 50
                    ).Value = nombreUsuario;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            cuenta = new cls_cuenta_acceso();

                            cuenta.CuentaID =
                                Convert.ToInt32(reader["CuentaID"]);

                            cuenta.NombreUsuario =
                                reader["NombreUsuario"].ToString();

                            cuenta.ContrasenaHash =
                                reader["ContrasenaHash"].ToString();

                            cuenta.Activo = true;
                        }
                    }
                }
            }

            if (cuenta == null)
                return false;

            return VerificarContrasena(
                contrasena, cuenta.ContrasenaHash);
        }
    }
}