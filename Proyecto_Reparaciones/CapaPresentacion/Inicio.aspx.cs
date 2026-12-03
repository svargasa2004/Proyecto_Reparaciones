using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace Proyecto_Reparaciones.CapaPresentacion
{
    public partial class Inicio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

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