<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Equipos.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Equipos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Equipos</title>
    <link rel="stylesheet" type="text/css" href="/css/Estilos.css?v=7">
</head>
<body>
    <form id="form1" runat="server">

        <div class="menu">
            <span class="marca">Reparaciones</span>
            <ul>
                <li><a href="Inicio.aspx">Inicio</a></li>
                <li><a href="Usuarios.aspx">Usuarios</a></li>
                <li><a class="active" href="Equipos.aspx">Equipos</a></li>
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
            <h1>Gestión de Equipos</h1>
        </div>
        <div class="tabla-centro">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ShowHeaderWhenEmpty="True" EmptyDataText="No hay equipos registrados.">
                <Columns>
                    <asp:BoundField DataField="EquipoID" HeaderText="ID de Equipo" />
                    <asp:BoundField DataField="TipoEquipo" HeaderText="Tipo de Equipo" />
                    <asp:BoundField DataField="Modelo" HeaderText="Modelo" />
                    <asp:BoundField DataField="UsuarioID" HeaderText="ID de Usuario" />
                    <asp:BoundField DataField="Usuario" HeaderText="Usuario" />
                </Columns>
            </asp:GridView>
        </div>
        <div class="formulario">
            <div class="campo">
                <asp:Label ID="lblequipoid" runat="server" Text="ID Equipo (editar/borrar)"></asp:Label>
                <asp:TextBox ID="txtequipoid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lbltipoequipo" runat="server" Text="Tipo de Equipo"></asp:Label>
                <asp:TextBox ID="txttipoequipo" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblmodelo" runat="server" Text="Modelo"></asp:Label>
                <asp:TextBox ID="txtmodelo" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblusuarioid" runat="server" Text="ID Usuario"></asp:Label>
                <asp:TextBox ID="txtusuarioid" runat="server"></asp:TextBox>
            </div>
        </div>

        <div class="botones">
            <asp:Button ID="btnAgregar" runat="server" CssClass="btn-agregar" Text="Agregar Equipo" OnClick="btnAgregar_Click" />
            <asp:Button ID="btnBorrar" runat="server" CssClass="btn-borrar" Text="Borrar Equipo" OnClick="btnBorrar_Click" />
            <asp:Button ID="btnEditar" runat="server" CssClass="btn-editar" Text="Editar Equipo" OnClick="btnEditar_Click" />
        </div>
        <div class="mensaje">
            <asp:Label ID="lblmensaje" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
