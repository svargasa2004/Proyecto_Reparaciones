using System;
using System.Data.SqlClient;
using System.Web.Security;
using Proyecto_Reparaciones.Capa_Logica;

namespace Proyecto_Reparaciones.CapaPresentacion
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnIniciarSesion_Click(
            object sender, EventArgs e)
        {
            string usuario = txtUsuario.Text.Trim();
            string contrasena = txtContrasena.Text;

            lblMensaje.Text = "";

            // Validar que ambos campos tengan información
            if (string.IsNullOrWhiteSpace(usuario) ||
                string.IsNullOrWhiteSpace(contrasena))
            {
                lblMensaje.Text =
                    "Debe ingresar su usuario y contraseña.";

                return;
            }

            try
            {
                bool accesoPermitido =
                    Login_Logica.ValidarCredenciales(
                        usuario, contrasena);

                if (accesoPermitido)
                {
                    // Registrar el inicio de sesión
                    FormsAuthentication.SetAuthCookie(
                        usuario, false);

                    Session["NombreUsuario"] = usuario;

                    // Redirigir a la página principal
                    Response.Redirect("Inicio.aspx", false);

                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
                else
                {
                    lblMensaje.Text =
                        "Usuario o contraseña incorrectos.";
                }
            }
            catch (SqlException)
            {
                lblMensaje.Text =
                    "No se pudo conectar con la base de datos.";
            }
        }
    }
}