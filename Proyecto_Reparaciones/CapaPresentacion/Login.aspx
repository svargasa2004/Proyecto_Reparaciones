<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Proyecto_Reparaciones.CapaPresentacion.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Inicio de Sesión</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #eef2f7;
        }

        .contenedor {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .login {
            background-color: white;
            padding: 35px;
            width: 400px;
            max-width: 100%;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.12);
        }

        h1 {
            text-align: center;
            color: #24456e;
            font-size: 25px;
        }

        .subtitulo {
            text-align: center;
            color: #64748b;
            margin-bottom: 30px;
        }

        .campo {
            margin-bottom: 20px;
        }

        .etiqueta {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-weight: bold;
        }

        .entrada {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 15px;
        }

        .entrada:focus {
            outline: 2px solid #24456e;
        }

        .boton {
            width: 100%;
            padding: 13px;
            background-color: #24456e;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        .boton:hover {
            background-color: #193451;
        }

        .mensaje {
            display: block;
            color: #b91c1c;
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .pie {
            text-align: center;
            color: #64748b;
            font-size: 12px;
            margin-top: 25px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="contenedor">
            <div class="login">

                <h1>Sistema de Reparaciones</h1>

                <p class="subtitulo">
                    Inicio de sesión
                </p>

                <div class="campo">

                    <asp:Label
                        ID="lblUsuario"
                        runat="server"
                        Text="Nombre de usuario"
                        AssociatedControlID="txtUsuario"
                        CssClass="etiqueta" />

                    <asp:TextBox
                        ID="txtUsuario"
                        runat="server"
                        CssClass="entrada"
                        MaxLength="50"
                        placeholder="Ingrese su usuario"
                        autocomplete="username" />

                </div>

                <div class="campo">

                    <asp:Label
                        ID="lblContrasena"
                        runat="server"
                        Text="Contraseña"
                        AssociatedControlID="txtContrasena"
                        CssClass="etiqueta" />

                    <asp:TextBox
                        ID="txtContrasena"
                        runat="server"
                        CssClass="entrada"
                        TextMode="Password"
                        placeholder="Ingrese su contraseña"
                        autocomplete="current-password" />

                </div>

                <asp:Button
                    ID="btnIniciarSesion"
                    runat="server"
                    Text="Iniciar sesión"
                    CssClass="boton"
                    OnClick="btnIniciarSesion_Click" />

                <asp:Label
                    ID="lblMensaje"
                    runat="server"
                    CssClass="mensaje" />

                <div class="pie">
                    Sistema de Gestión de Reparaciones
                </div>

            </div>
        </div>

    </form>
</body>
</html>