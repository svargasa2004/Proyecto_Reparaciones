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
    public partial class Reparaciones : System.Web.UI.Page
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
            DataTable tabla = Capa_Logica.Reparacion_Logica.Consultarreparaciones();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txtreparacionid.Text = "";
            txtequipoid.Text = "";
            txttecnicoid.Text = "";
            txtfecha.Text = "";
            ddlestado.SelectedIndex = 0;
            txtequipoid.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            int equipoID, tecnicoID;
            DateTime fecha;
            if (!int.TryParse(txtequipoid.Text, out equipoID) || !int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "El ID de equipo y el ID de técnico deben ser números.";
                return;
            }
            if (!DateTime.TryParse(txtfecha.Text, out fecha))
            {
                lblmensaje.Text = "Seleccione una fecha.";
                return;
            }

            if (Capa_Logica.Reparacion_Logica.Agregarreparaciones(equipoID, tecnicoID, fecha, ddlestado.SelectedValue) > 0)
            {
                lblmensaje.Text = "Reparación agregada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar. Revise que el ID de equipo y el de técnico existan.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int reparacionID, equipoID, tecnicoID;
            DateTime fecha;
            if (!int.TryParse(txtreparacionid.Text, out reparacionID))
            {
                lblmensaje.Text = "Escriba un ID de reparación válido.";
                return;
            }
            if (!int.TryParse(txtequipoid.Text, out equipoID) || !int.TryParse(txttecnicoid.Text, out tecnicoID))
            {
                lblmensaje.Text = "El ID de equipo y el ID de técnico deben ser números.";
                return;
            }
            if (!DateTime.TryParse(txtfecha.Text, out fecha))
            {
                lblmensaje.Text = "Seleccione una fecha.";
                return;
            }

            if (Capa_Logica.Reparacion_Logica.Modificarreparaciones(reparacionID, equipoID, tecnicoID, fecha, ddlestado.SelectedValue) > 0)
            {
                lblmensaje.Text = "Reparación modificada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo modificar. Revise que los ID de reparación, equipo y técnico existan.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int reparacionID;
            if (!int.TryParse(txtreparacionid.Text, out reparacionID))
            {
                lblmensaje.Text = "Escriba un ID de reparación válido.";
                return;
            }

            if (Capa_Logica.Reparacion_Logica.Borrarreparaciones(reparacionID) > 0)
            {
                lblmensaje.Text = "Reparación borrada.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No existe una reparación con ese ID.";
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
