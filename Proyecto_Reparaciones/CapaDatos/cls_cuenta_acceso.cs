using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.CapaDatos
{
    public class cls_cuenta_acceso
    {
        private int cuentaID;

        public int CuentaID
        {
            get { return cuentaID; }
            set { cuentaID = value; }
        }

        private string nombreUsuario;

        public string NombreUsuario
        {
            get { return nombreUsuario; }
            set { nombreUsuario = value; }
        }

        private string contrasenaHash;

        public string ContrasenaHash
        {
            get { return contrasenaHash; }
            set { contrasenaHash = value; }
        }

        private bool activo;

        public bool Activo
        {
            get { return activo; }
            set { activo = value; }
        }
    }
}