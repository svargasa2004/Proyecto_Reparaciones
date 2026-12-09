<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reparaciones.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Reparaciones" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Reparaciones</title>
    <link rel="stylesheet" type="text/css" href="/css/Estilos.css?v=7">
</head>
<body>
    <form id="form1" runat="server">

        <div class="menu">
            <span class="marca">Reparaciones</span>
            <ul>
                <li><a href="Inicio.aspx">Inicio</a></li>
                <li><a href="Usuarios.aspx">Usuarios</a></li>
                <li><a href="Equipos.aspx">Equipos</a></li>
                <li><a href="Tecnicos.aspx">Técnicos</a></li>
                <li><a class="active" href="Reparaciones.aspx">Reparaciones</a></li>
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
            <h1>Gestión de Reparaciones</h1>
        </div>
        <div class="tabla-centro">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ShowHeaderWhenEmpty="True" EmptyDataText="No hay reparaciones registradas.">
                <Columns>
                    <asp:BoundField DataField="ReparacionID" HeaderText="ID de Reparación" />
                    <asp:BoundField DataField="EquipoID" HeaderText="ID de Equipo" />
                    <asp:BoundField DataField="TecnicoID" HeaderText="ID de Técnico" />
                    <asp:BoundField DataField="Tecnico" HeaderText="Técnico" />
                    <asp:BoundField DataField="FechaSolicitud" HeaderText="Fecha de Solicitud" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="Estado" HeaderText="Estado" />
                </Columns>
            </asp:GridView>
        </div>
        <div class="formulario">
            <div class="campo">
                <asp:Label ID="lblreparacionid" runat="server" Text="ID Reparación (editar/borrar)"></asp:Label>
                <asp:TextBox ID="txtreparacionid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblequipoid" runat="server" Text="ID Equipo"></asp:Label>
                <asp:TextBox ID="txtequipoid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lbltecnicoid" runat="server" Text="ID Técnico"></asp:Label>
                <asp:TextBox ID="txttecnicoid" runat="server"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblfecha" runat="server" Text="Fecha Solicitud"></asp:Label>
                <asp:TextBox ID="txtfecha" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <div class="campo">
                <asp:Label ID="lblestado" runat="server" Text="Estado"></asp:Label>
                <asp:DropDownList ID="ddlestado" runat="server">
                    <asp:ListItem>Pendiente</asp:ListItem>
                    <asp:ListItem>En proceso</asp:ListItem>
                    <asp:ListItem>Terminada</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="botones">
            <asp:Button ID="btnAgregar" runat="server" CssClass="btn-agregar" Text="Agregar Reparación" OnClick="btnAgregar_Click" />
            <asp:Button ID="btnBorrar" runat="server" CssClass="btn-borrar" Text="Borrar Reparación" OnClick="btnBorrar_Click" />
            <asp:Button ID="btnEditar" runat="server" CssClass="btn-editar" Text="Editar Reparación" OnClick="btnEditar_Click" />
        </div>
        <div class="mensaje">
            <asp:Label ID="lblmensaje" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
