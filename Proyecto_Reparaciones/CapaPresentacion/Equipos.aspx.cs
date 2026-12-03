using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace Proyecto_Reparaciones.CapaPresentacion
{
    public partial class Equipos : System.Web.UI.Page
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
            DataTable tabla = Capa_Logica.Equipo_Logica.Consultarequipos();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txtequipoid.Text = "";
            txttipoequipo.Text = "";
            txtmodelo.Text = "";
            txtusuarioid.Text = "";
            txttipoequipo.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            int usuarioID;
            if (txttipoequipo.Text.Trim() == "" || txtmodelo.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el tipo de equipo y el modelo.";
                return;
            }
            if (!int.TryParse(txtusuarioid.Text, out usuarioID))
            {
                lblmensaje.Text = "El ID de usuario debe ser un número.";
                return;
            }

            if (Capa_Logica.Equipo_Logica.Agregarequipos(txttipoequipo.Text, txtmodelo.Text, usuarioID) > 0)
            {
                lblmensaje.Text = "Equipo agregado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar. Revise que el ID de usuario exista en la página Usuarios.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int equipoID, usuarioID;
            if (!int.TryParse(txtequipoid.Text, out equipoID))
            {
                lblmensaje.Text = "Escriba un ID de equipo válido.";
                return;
            }
            if (txttipoequipo.Text.Trim() == "" || txtmodelo.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el tipo de equipo y el modelo.";
                return;
            }
            if (!int.TryParse(txtusuarioid.Text, out usuarioID))
            {
                lblmensaje.Text = "El ID de usuario debe ser un número.";
                return;
            }

            if (Capa_Logica.Equipo_Logica.Modificarequipos(equipoID, txttipoequipo.Text, txtmodelo.Text, usuarioID) > 0)
            {
                lblmensaje.Text = "Equipo modificado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo modificar. Revise que el ID de equipo y el de usuario existan.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int equipoID;
            if (!int.TryParse(txtequipoid.Text, out equipoID))
            {
                lblmensaje.Text = "Escriba un ID de equipo válido.";
                return;
            }

            if (Capa_Logica.Equipo_Logica.Borrarequipos(equipoID) > 0)
            {
                lblmensaje.Text = "Equipo borrado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo borrar. El ID no existe o el equipo tiene reparaciones.";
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
