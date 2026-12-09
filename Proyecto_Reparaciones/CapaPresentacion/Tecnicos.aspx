<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tecnicos.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Tecnicos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Técnicos</title>
    <link rel="stylesheet" type="text/css" href="/css/Estilos.css?v=7">
</head>
<body>
    <form id="form1" runat="server">

        <div class="menu">
            <span class="marca">Proyecto Reparaciones</span>
            <ul>
                <li><a href="Inicio.aspx">Inicio</a></li>
                <li><a href="Usuarios.aspx">Usuarios</a></li>
                <li><a href="Equipos.aspx">Equipos</a></li>
                <li><a class="active" href="Tecnicos.aspx">Técnicos</a></li>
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
            <h1>Gestión de Técnicos</h1>
        </div>
        <div class="tabla-centro">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ShowHeaderWhenEmpty="True" EmptyDataText="No hay técnicos registrados.">
                <Columns>
                    <asp:BoundField DataField="TecnicoID" HeaderText="ID de Técnico" />
                    <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                    <asp:BoundField DataField="Especialidad" HeaderText="Especialidad" />
                </Columns>
            </asp:GridView>
        </div>
        <div class="formulario">
            <div class="campo">
                <asp:Label ID="lbltecnicoid" runat="server" Text="ID Técnico (editar/borrar)"></asp:Label>
                <asp:TextBox ID="txttecnicoid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblnombre" runat="server" Text="Nombre"></asp:Label>
                <asp:TextBox ID="txtnombre" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblespecialidad" runat="server" Text="Especialidad"></asp:Label>
                <asp:TextBox ID="txtespecialidad" runat="server"></asp:TextBox>
            </div>
        </div>

        <div class="botones">
            <asp:Button ID="btnAgregar" runat="server" CssClass="btn-agregar" Text="Agregar Técnico" OnClick="btnAgregar_Click" />
            <asp:Button ID="btnBorrar" runat="server" CssClass="btn-borrar" Text="Borrar Técnico" OnClick="btnBorrar_Click" />
            <asp:Button ID="btnEditar" runat="server" CssClass="btn-editar" Text="Editar Técnico" OnClick="btnEditar_Click" />
        </div>
        <div class="mensaje">
            <asp:Label ID="lblmensaje" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
