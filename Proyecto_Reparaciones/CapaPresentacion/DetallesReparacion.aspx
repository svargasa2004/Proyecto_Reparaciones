<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DetallesReparacion.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.DetallesReparacion" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Detalles de Reparación</title>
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
                <li><a href="Tecnicos.aspx">Técnicos</a></li>
                <li><a href="Reparaciones.aspx">Reparaciones</a></li>
                <li><a href="Asignaciones.aspx">Asignaciones</a></li>
                <li><a class="active" href="DetallesReparacion.aspx">Detalles</a></li>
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
            <h1>Gestión de Detalles de Reparación</h1>
        </div>
        <div class="tabla-centro">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ShowHeaderWhenEmpty="True" EmptyDataText="No hay detalles de reparación registrados.">
                <Columns>
                    <asp:BoundField DataField="DetalleID" HeaderText="ID de Detalle" />
                    <asp:BoundField DataField="ReparacionID" HeaderText="ID de Reparación" />
                    <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />
                    <asp:BoundField DataField="FechaInicio" HeaderText="Fecha de Inicio" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="FechaFin" HeaderText="Fecha de Fin" DataFormatString="{0:dd/MM/yyyy}" NullDisplayText="Sin finalizar" />
                </Columns>
            </asp:GridView>
        </div>
        <div class="formulario">
            <div class="campo">
                <asp:Label ID="lbldetalleid" runat="server" Text="ID Detalle (editar/borrar)"></asp:Label>
                <asp:TextBox ID="txtdetalleid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblreparacionid" runat="server" Text="ID Reparación"></asp:Label>
                <asp:TextBox ID="txtreparacionid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lbldescripcion" runat="server" Text="Descripción"></asp:Label>
                <asp:TextBox ID="txtdescripcion" runat="server" MaxLength="200"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblfechainicio" runat="server" Text="Fecha de Inicio"></asp:Label>
                <asp:TextBox ID="txtfechainicio" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblfechafin" runat="server" Text="Fecha de Fin (opcional)"></asp:Label>
                <asp:TextBox ID="txtfechafin" runat="server" TextMode="Date"></asp:TextBox>
            </div>
        </div>

        <div class="botones">
            <asp:Button ID="btnAgregar" runat="server" CssClass="btn-agregar" Text="Agregar Detalle" OnClick="btnAgregar_Click" />
            <asp:Button ID="btnBorrar" runat="server" CssClass="btn-borrar" Text="Borrar Detalle" OnClick="btnBorrar_Click" />
            <asp:Button ID="btnEditar" runat="server" CssClass="btn-editar" Text="Editar Detalle" OnClick="btnEditar_Click" />
        </div>
        <div class="mensaje">
            <asp:Label ID="lblmensaje" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>