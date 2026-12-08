    


USE Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarDetallesReparacion
as
begin
    select
        d.DetalleID,
        d.ReparacionID,
        d.Descripcion,
        d.Costo
    from DetallesReparacion d
    inner join Reparaciones r on d.ReparacionID = r.ReparacionID
    order by d.DetalleID
end
GO

create or alter procedure sp_InsertarDetalleReparacion
    @ReparacionID int,
    @Descripcion varchar(200),
    @Costo decimal(10,2)
as
begin
    insert into DetallesReparacion (ReparacionID, Descripcion, Costo)
    values (@ReparacionID, @Descripcion, @Costo)
end
GO

create or alter procedure sp_ModificarDetalleReparacion
    @DetalleID int,
    @ReparacionID int,
    @Descripcion varchar(200),
    @Costo decimal(10,2)
as
begin
    update DetallesReparacion
    set ReparacionID = @ReparacionID,
        Descripcion = @Descripcion,
        Costo = @Costo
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