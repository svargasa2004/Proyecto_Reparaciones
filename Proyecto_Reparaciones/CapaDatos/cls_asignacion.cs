using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.CapaDatos
{
    public class cls_asignacion
    {
		private int asignacionID;

		public int AsignacionID
		{
			get { return asignacionID; }
			set { asignacionID = value; }
		}

		private int reparacionID;

		public int ReparacionID
		{
			get { return reparacionID; }
			set { reparacionID = value; }
		}

		private int tecnicoID;

		public int TecnicoID
		{
			get { return tecnicoID; }
			set { tecnicoID = value; }
		}

		private DateTime fechaAsignacion;

		public DateTime FechaAsignacion
		{
			get { return fechaAsignacion; }
			set { fechaAsignacion = value; }
		}
	}
}
