using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.CapaDatos
{
    public class cls_detalles_reparacion
    {
        private int detalleID;

        public int DetalleID
        {
            get { return detalleID; }
            set { detalleID = value; }
        }

        private int reparacionID;

        public int ReparacionID
        {
            get { return reparacionID; }
            set { reparacionID = value; }
        }

        private string descripcion;

        public string Descripcion
        {
            get { return descripcion; }
            set { descripcion = value; }
        }

        private DateTime fechaInicio;

        public DateTime FechaInicio
        {
            get { return fechaInicio; }
            set { fechaInicio = value; }
        }

        private DateTime? fechaFin;

        public DateTime? FechaFin
        {
            get { return fechaFin; }
            set { fechaFin = value; }
        }
    }
}