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
    public partial class Asignaciones : System.Web.UI.Page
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
            DataTable tabla = Capa_Logica.Asignacion_Logica.Consultarasignaciones();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txtasignacionid.Text = "";
            txtreparacionid.Text = "";
            txttecnicoid.Text = "";
            txtfecha.Text = "";
            txtreparacionid.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            int reparacionID, tecnicoID;
            DateTime fecha;
            if (!int.TryParse(txtreparacionid.Text, out reparacionID) || !int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "El ID de reparación y el ID de técnico deben ser números.";
                return;
            }
            if (!DateTime.TryParse(txtfecha.Text, out fecha))
            {
                lblmensaje.Text = "Seleccione una fecha.";
                return;
            }

            if (Capa_Logica.Asignacion_Logica.Agregarasignaciones(reparacionID, tecnicoID, fecha) > 0)
            {
                lblmensaje.Text = "Asignación agregada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar. Revise que el ID de reparación y el de técnico existan.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int asignacionID, reparacionID, tecnicoID;
            DateTime fecha;
            if (!int.TryParse(txtasignacionid.Text, out asignacionID))
            {
                lblmensaje.Text = "Escriba un ID de asignación válido.";
                return;
            }
            if (!int.TryParse(txtreparacionid.Text, out reparacionID) || !int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "El ID de reparación y el ID de técnico deben ser números.";
                return;
            }
            if (!DateTime.TryParse(txtfecha.Text, out fecha))
            {
                lblmensaje.Text = "Seleccione una fecha.";
                return;
            }

            if (Capa_Logica.Asignacion_Logica.Modificarasignaciones(asignacionID, reparacionID, tecnicoID, fecha) > 0)
            {
                lblmensaje.Text = "Asignación modificada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo modificar. Revise que los ID de asignación, reparación y técnico existan.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int asignacionID;
            if (!int.TryParse(txtasignacionid.Text, out asignacionID))
            {
                lblmensaje.Text = "Escriba un ID de asignación válido.";
                return;
            }

            if (Capa_Logica.Asignacion_Logica.Borrarasignaciones(asignacionID) > 0)
            {
                lblmensaje.Text = "Asignación borrada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No existe una asignación con ese ID.";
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
