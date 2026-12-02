using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.Capa_Logica
{
    public class Tecnico_Logica
    {
        public static int Agregartecnicos(string nombre, string especialidad)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    string sql = @"
                        declare @id int;

                        if not exists (select 1 from Tecnicos where TecnicoID = 1)
                            set @id = 1;
                        else
                            select @id = min(TecnicoID) + 1 from Tecnicos t
                            where not exists (select 1 from Tecnicos t2 where t2.TecnicoID = t.TecnicoID + 1);

                        set identity_insert Tecnicos on;
                        insert into Tecnicos (TecnicoID, Nombre, Especialidad) values (@id, @nombre, @especialidad);
                        set identity_insert Tecnicos off;";

                    SqlCommand cmd = new SqlCommand(sql, Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@nombre", nombre));
                    cmd.Parameters.Add(new SqlParameter("@especialidad", especialidad));

                    retorno = cmd.ExecuteNonQuery();
                }
            }
            catch (System.Data.SqlClient.SqlException ex)
            {
                retorno = 0;
            }
            finally
            {
                Conn.Close();
            }

            return retorno;
        }

        public static int Modificartecnicos(int tecnicoID, string nombre, string especialidad)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("update Tecnicos set Nombre=@nombre, Especialidad=@especialidad where TecnicoID=@tecnicoID", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@tecnicoID", tecnicoID));
                    cmd.Parameters.Add(new SqlParameter("@nombre", nombre));
                    cmd.Parameters.Add(new SqlParameter("@especialidad", especialidad));

                    retorno = cmd.ExecuteNonQuery();
                }
            }
            catch (System.Data.SqlClient.SqlException ex)
            {
                retorno = 0;
            }
            finally
            {
                Conn.Close();
            }

            return retorno;
        }

        public static int Borrartecnicos(int tecnicoID)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("Delete from Tecnicos where TecnicoID=@tecnicoID", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@tecnicoID", tecnicoID));

                    retorno = cmd.ExecuteNonQuery();
                }
            }
            catch (System.Data.SqlClient.SqlException ex)
            {
                retorno = 0;
            }
            finally
            {
                Conn.Close();
            }

            return retorno;
        }

        public static DataTable Consultartecnicos()
        {
            DataTable tabla = new DataTable();
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("select * from Tecnicos", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(tabla);
                }
            }
            catch (System.Data.SqlClient.SqlException ex)
            {
                tabla = null; // null = error de conexión
            }
            finally
            {
                Conn.Close();
            }

            return tabla;
        }
    }
}
