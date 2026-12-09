using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_Reparaciones.CapaPresentacion
{
    public partial class DetallesReparacion : System.Web.UI.Page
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
            DataTable tabla = Capa_Logica.DetallesReparacion_Logica.Consultardetallesreparacion();
            if (tabla == null)
            {
                lblmensaje.Text = "No se pudo conectar a la base de datos. Revise la conexión en Web.config.";
            }
            GridView1.DataSource = tabla;
            GridView1.DataBind();
        }

        protected void LimpiarCampos()
        {
            txtdetalleid.Text = "";
            txtreparacionid.Text = "";
            txtdescripcion.Text = "";
            txtfechainicio.Text = "";
            txtfechafin.Text = "";
            txtreparacionid.Focus();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            int reparacionID;
            DateTime fechaInicio;
            DateTime? fechaFin = null;
            if (!int.TryParse(txtreparacionid.Text, out reparacionID))
            {
                lblmensaje.Text = "El ID de reparación debe ser un número.";
                return;
            }
            if (txtdescripcion.Text.Trim() == "")
            {
                lblmensaje.Text = "Escriba la descripción del detalle.";
                return;
            }
            if (!DateTime.TryParse(txtfechainicio.Text, out fechaInicio))
            {
                lblmensaje.Text = "Seleccione la fecha de inicio.";
                return;
            }
            if (txtfechafin.Text.Trim() != "")
            {
                DateTime fecha;
                if (!DateTime.TryParse(txtfechafin.Text, out fecha))
                {
                    lblmensaje.Text = "La fecha de fin no es válida.";
                    return;
                }
                fechaFin = fecha;
            }
            if (fechaFin.HasValue && fechaFin.Value < fechaInicio)
            {
                lblmensaje.Text = "La fecha de fin no puede ser anterior a la fecha de inicio.";
                return;
            }

            if (Capa_Logica.DetallesReparacion_Logica.Agregardetallesreparacion(reparacionID, txtdescripcion.Text.Trim(), fechaInicio, fechaFin) > 0)
            {
                lblmensaje.Text = "Detalle agregado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo agregar. Revise que el ID de reparación exista.";
            }
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            int detalleID, reparacionID;
            DateTime fechaInicio;
            DateTime? fechaFin = null;
            if (!int.TryParse(txtdetalleid.Text, out detalleID))
            {
                lblmensaje.Text = "Escriba un ID de detalle válido.";
                return;
            }
            if (!int.TryParse(txtreparacionid.Text, out reparacionID))
            {
                lblmensaje.Text = "El ID de reparación debe ser un número.";
                return;
            }
            if (txtdescripcion.Text.Trim() == "")
            {
                lblmensaje.Text = "Escriba la descripción del detalle.";
                return;
            }
            if (!DateTime.TryParse(txtfechainicio.Text, out fechaInicio))
            {
                lblmensaje.Text = "Seleccione la fecha de inicio.";
                return;
            }
            if (txtfechafin.Text.Trim() != "")
            {
                DateTime fecha;
                if (!DateTime.TryParse(txtfechafin.Text, out fecha))
                {
                    lblmensaje.Text = "La fecha de fin no es válida.";
                    return;
                }
                fechaFin = fecha;
            }
            if (fechaFin.HasValue && fechaFin.Value < fechaInicio)
            {
                lblmensaje.Text = "La fecha de fin no puede ser anterior a la fecha de inicio.";
                return;
            }

            if (Capa_Logica.DetallesReparacion_Logica.Modificardetallesreparacion(detalleID, reparacionID, txtdescripcion.Text.Trim(), fechaInicio, fechaFin) > 0)
            {
                lblmensaje.Text = "Detalle modificado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No se pudo modificar. Revise que los ID de detalle y de reparación existan.";
            }
        }

        protected void btnBorrar_Click(object sender, EventArgs e)
        {
            int detalleID;
            if (!int.TryParse(txtdetalleid.Text, out detalleID))
            {
                lblmensaje.Text = "Escriba un ID de detalle válido.";
                return;
            }

            if (Capa_Logica.DetallesReparacion_Logica.Borrardetallesreparacion(detalleID) > 0)
            {
                lblmensaje.Text = "Detalle borrado.";
                LlenarGrid();
                LimpiarCampos();
            }
            else
            {
                lblmensaje.Text = "No existe un detalle con ese ID.";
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

