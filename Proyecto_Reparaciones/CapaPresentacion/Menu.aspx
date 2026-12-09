<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Menu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Reparaciones</title>
    <link rel="stylesheet" type="text/css" href="/css/Estilos.css?v=7">
</head>
<body>
    <form id="form1" runat="server">
        <div class="menu">
            <span class="marca">Reparaciones</span>
            <ul>
                <li><a class="active" href="Inicio.aspx">Inicio</a></li>
                <li><a href="Usuarios.aspx">Usuarios</a></li>
                <li><a href="Equipos.aspx">Equipos</a></li>
                <li><a href="Tecnicos.aspx">Técnicos</a></li>
                <li><a href="Reparaciones.aspx">Reparaciones</a></li>
                <li><a href="Asignaciones.aspx">Asignaciones</a></li>
                <li><a href="DetallesReparacion.aspx">Detalles</a></li>
                <li>
                    <asp:LinkButton
                        ID="btnCerrarSesion"
                        runat="server"
                        OnClick="btnCerrarSesion_Click">
                        Cerrar sesión
                    </asp:LinkButton>
                </li>
            </ul>
        </div>
    </form>
</body>
</html>
