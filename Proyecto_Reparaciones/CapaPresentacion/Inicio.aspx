<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Inicio" %>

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
                        CausesValidation="false"
                        OnClick="btnCerrarSesion_Click">
                        Cerrar sesión
                    </asp:LinkButton>
                </li>
            </ul>
        </div>
        <div>
            <h1>Reparaciones</h1>
        </div>
        <div class="imagen-inicio">
            <asp:Image ID="Image1" runat="server" Height="447px" ImageUrl="~/Imagenes/Foto UH.png" Width="447px" />
        </div>
    </form>
</body>
</html>
