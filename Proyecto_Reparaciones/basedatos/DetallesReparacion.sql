    


USE Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarDetallesReparacion
as
begin
    select
        DetalleID,
        ReparacionID,
        Descripcion,
        FechaInicio,
        FechaFin
    from DetallesReparacion
    order by DetalleID
end
GO

create or alter procedure sp_InsertarDetalleReparacion
    @ReparacionID int,
    @Descripcion varchar(200),
    @FechaInicio date,
    @FechaFin date = null
as
begin
    insert into DetallesReparacion (ReparacionID, Descripcion, FechaInicio, FechaFin)
    values (@ReparacionID, @Descripcion, @FechaInicio, @FechaFin)
end
GO

create or alter procedure sp_ModificarDetalleReparacion
    @DetalleID int,
    @ReparacionID int,
    @Descripcion varchar(200),
    @FechaInicio date,
    @FechaFin date = null
as
begin
    update DetallesReparacion
    set ReparacionID = @ReparacionID,
        Descripcion = @Descripcion,
        FechaInicio = @FechaInicio,
        FechaFin = @FechaFin
    where DetalleID = @DetalleID
end
GO

create or alter procedure sp_BorrarDetalleReparacion
    @DetalleID int
as
begin
    delete from DetallesReparacion
    where DetalleID = @DetalleID
end
GO



