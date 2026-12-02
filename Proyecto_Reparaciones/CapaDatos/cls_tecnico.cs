using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Proyecto_Reparaciones.CapaDatos
{
    public class cls_tecnico
    {
		private int tecnicoID;

		public int TecnicoID
		{
			get { return tecnicoID; }
			set { tecnicoID = value; }
		}

		private string nombre;

		public string Nombre
		{
			get { return nombre; }
			set { nombre = value; }
		}

		private string especialidad;

		public string Especialidad
		{
			get { return especialidad; }
			set { especialidad = value; }
		}
	}
}
