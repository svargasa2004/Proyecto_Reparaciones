using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.Capa_Logica
{
    public class Reparacion_Logica
    {
        public static int Agregarreparaciones(int equipoID, int tecnicoID, DateTime fechaSolicitud, string estado)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("Insert into Reparaciones (EquipoID, TecnicoID, FechaSolicitud, Estado) values (@equipoID,@tecnicoID,@fechaSolicitud,@estado)", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@equipoID", equipoID));
                    cmd.Parameters.Add(new SqlParameter("@tecnicoID", tecnicoID));
                    cmd.Parameters.Add(new SqlParameter("@fechaSolicitud", fechaSolicitud));
                    cmd.Parameters.Add(new SqlParameter("@estado", estado));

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

        public static int Modificarreparaciones(int reparacionID, int equipoID, int tecnicoID, DateTime fechaSolicitud, string estado)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("update Reparaciones set EquipoID=@equipoID, TecnicoID=@tecnicoID, FechaSolicitud=@fechaSolicitud, Estado=@estado where ReparacionID=@reparacionID", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@reparacionID", reparacionID));
                    cmd.Parameters.Add(new SqlParameter("@equipoID", equipoID));
                    cmd.Parameters.Add(new SqlParameter("@tecnicoID", tecnicoID));
                    cmd.Parameters.Add(new SqlParameter("@fechaSolicitud", fechaSolicitud));
                    cmd.Parameters.Add(new SqlParameter("@estado", estado));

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

        public static int Borrarreparaciones(int reparacionID)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("Delete from Reparaciones where ReparacionID=@reparacionID", Conn)
                    {
                        CommandType = CommandType.Text
                    };
                    cmd.Parameters.Add(new SqlParameter("@reparacionID", reparacionID));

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

        public static DataTable Consultarreparaciones()
        {
            DataTable tabla = new DataTable();
            SqlConnection Conn = new SqlConnection();
            try
            {
                using (Conn = Capa_Logica.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("select r.ReparacionID, r.EquipoID, r.TecnicoID, t.Nombre as Tecnico, r.FechaSolicitud, r.Estado from Reparaciones r inner join Tecnicos t on r.TecnicoID = t.TecnicoID", Conn)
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
