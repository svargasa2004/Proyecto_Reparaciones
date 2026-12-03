use Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarEquipos
as
begin
    select
        e.EquipoID,
        e.TipoEquipo,
        e.Modelo,
        e.UsuarioID,
        u.Nombre as Usuario
    from Equipos e
    inner join Usuarios u on e.UsuarioID = u.UsuarioID
    order by e.EquipoID
end
GO

create or alter procedure sp_InsertarEquipo
    @TipoEquipo varchar(50),
    @Modelo varchar(50),
    @UsuarioID int
as
begin
    insert into Equipos (TipoEquipo, Modelo, UsuarioID)
    values (@TipoEquipo, @Modelo, @UsuarioID)
end
GO

create or alter procedure sp_ModificarEquipo
    @EquipoID int,
    @TipoEquipo varchar(50),
    @Modelo varchar(50),
    @UsuarioID int
as
begin
    update Equipos
    set TipoEquipo = @TipoEquipo,
        Modelo = @Modelo,
        UsuarioID = @UsuarioID
    where EquipoID = @EquipoID
end
GO

create or alter procedure sp_BorrarEquipo
    @EquipoID int
as
begin
    delete from Equipos
    where EquipoID = @EquipoID
end
GO
