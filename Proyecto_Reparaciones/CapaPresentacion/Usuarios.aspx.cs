using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace Proyecto_Reparaciones.CapaPresentacion
{
    public partial class Usuarios : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LlenarGrid();
            }
        }

        protected void LlenarGrid()
        {
            DataTable tabla = Capa_Logica.Usuario_Logica.Consultarusuarios();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txtusuarioid.Text = "";
            txtnombre.Text = "";
            txtcorreo.Text = "";
            txttelefono.Text = "";
            txtnombre.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (txtnombre.Text.Trim() == "" || txtcorreo.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el nombre y el correo.";
                return;
            }

            if (Capa_Logica.Usuario_Logica.Agregarusuarios(txtnombre.Text, txtcorreo.Text, txttelefono.Text.Trim()) > 0)
            {
                lblmensaje.Text = "Usuario agregado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar el usuario.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int usuarioID;
            if (!int.TryParse(txtusuarioid.Text, out usuarioID))
            {
                lblmensaje.Text = "Escriba un ID de usuario válido.";
                return;
            }
            if (txtnombre.Text.Trim() == "" || txtcorreo.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el nombre y el correo.";
                return;
            }

            if (Capa_Logica.Usuario_Logica.Modificarusuarios(usuarioID, txtnombre.Text, txtcorreo.Text, txttelefono.Text.Trim()) > 0)
            {
                lblmensaje.Text = "Usuario modificado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No existe un usuario con ese ID.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int usuarioID;
            if (!int.TryParse(txtusuarioid.Text, out usuarioID))
            {
                lblmensaje.Text = "Escriba un ID de usuario válido.";
                return;
            }

            if (Capa_Logica.Usuario_Logica.Borrarusuarios(usuarioID) > 0)
            {
                lblmensaje.Text = "Usuario borrado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo borrar. El ID no existe o el usuario tiene equipos registrados.";
            }
        }

        protected void btnCerrarSesion_Click(
            object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();

            Session.Clear();

            Session.Abandon();

            Response.Redirect("Login.aspx", false);

            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
