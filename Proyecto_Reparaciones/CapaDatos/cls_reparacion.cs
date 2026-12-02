using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.CapaDatos
{
    public class cls_reparacion
    {
		private int reparacionID;

		public int ReparacionID
		{
			get { return reparacionID; }
			set { reparacionID = value; }
		}

		private int equipoID;

		public int EquipoID
		{
			get { return equipoID; }
			set { equipoID = value; }
		}

		private int tecnicoID;

		public int TecnicoID
		{
			get { return tecnicoID; }
			set { tecnicoID = value; }
		}

		private DateTime fechaSolicitud;

		public DateTime FechaSolicitud
		{
			get { return fechaSolicitud; }
			set { fechaSolicitud = value; }
		}

		private string estado;

		public string Estado
		{
			get { return estado; }
			set { estado = value; }
		}
	}
}
