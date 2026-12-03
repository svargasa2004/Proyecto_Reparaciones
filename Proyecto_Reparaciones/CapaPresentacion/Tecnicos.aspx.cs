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
    public partial class Tecnicos : System.Web.UI.Page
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
            DataTable tabla = Capa_Logica.Tecnico_Logica.Consultartecnicos();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txttecnicoid.Text = "";
            txtnombre.Text = "";
            txtespecialidad.Text = "";
            txtnombre.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (txtnombre.Text.Trim() == "" || txtespecialidad.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el nombre y la especialidad.";
                return;
            }

            if (Capa_Logica.Tecnico_Logica.Agregartecnicos(txtnombre.Text, txtespecialidad.Text) > 0)
            {
                lblmensaje.Text = "Técnico agregado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar el técnico.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int tecnicoID;
            if (!int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "Escriba un ID de técnico válido.";
                return;
            }
            if (txtnombre.Text.Trim() == "" || txtespecialidad.Text.Trim() == "")
            {
                lblmensaje.Text = "Debe escribir el nombre y la especialidad.";
                return;
            }

            if (Capa_Logica.Tecnico_Logica.Modificartecnicos(tecnicoID, txtnombre.Text, txtespecialidad.Text) > 0)
            {
                lblmensaje.Text = "Técnico modificado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No existe un técnico con ese ID.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int tecnicoID;
            if (!int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "Escriba un ID de técnico válido.";
                return;
            }

            if (Capa_Logica.Tecnico_Logica.Borrartecnicos(tecnicoID) > 0)
            {
                lblmensaje.Text = "Técnico borrado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo borrar. El ID no existe o el técnico tiene reparaciones asignadas.";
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
