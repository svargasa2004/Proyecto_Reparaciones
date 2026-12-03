use Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarUsuarios
as
begin
    select UsuarioID, Nombre, CorreoElectronico, Telefono
    from Usuarios
    order by UsuarioID
end
GO

create or alter procedure sp_InsertarUsuario
    @Nombre varchar(50),
    @CorreoElectronico varchar(100),
    @Telefono varchar(20) = null
as
begin
    insert into Usuarios (Nombre, CorreoElectronico, Telefono)
    values (@Nombre, @CorreoElectronico, @Telefono)
end
GO

create or alter procedure sp_ModificarUsuario
    @UsuarioID int,
    @Nombre varchar(50),
    @CorreoElectronico varchar(100),
    @Telefono varchar(20) = null
as
begin
    update Usuarios
    set Nombre = @Nombre,
        CorreoElectronico = @CorreoElectronico,
        Telefono = @Telefono
    where UsuarioID = @UsuarioID
end
GO

create or alter procedure sp_BorrarUsuario
    @UsuarioID int
as
begin
    delete from Usuarios
    where UsuarioID = @UsuarioID
end
GO
