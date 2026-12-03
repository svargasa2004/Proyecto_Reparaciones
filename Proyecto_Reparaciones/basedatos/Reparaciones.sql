use Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarReparaciones
as
begin
    select
        r.ReparacionID,
        r.EquipoID,
        r.TecnicoID,
        t.Nombre as Tecnico,
        r.FechaSolicitud,
        r.Estado
    from Reparaciones r
    inner join Tecnicos t on r.TecnicoID = t.TecnicoID
    order by r.ReparacionID
end
GO

create or alter procedure sp_InsertarReparacion
    @EquipoID int,
    @TecnicoID int,
    @FechaSolicitud date,
    @Estado varchar(20)
as
begin
    insert into Reparaciones (EquipoID, TecnicoID, FechaSolicitud, Estado)
    values (@EquipoID, @TecnicoID, @FechaSolicitud, @Estado)
end
GO

create or alter procedure sp_ModificarReparacion
    @ReparacionID int,
    @EquipoID int,
    @TecnicoID int,
    @FechaSolicitud date,
    @Estado varchar(20)
as
begin
    update Reparaciones
    set EquipoID = @EquipoID,
        TecnicoID = @TecnicoID,
        FechaSolicitud = @FechaSolicitud,
        Estado = @Estado
    where ReparacionID = @ReparacionID
end
GO

create or alter procedure sp_BorrarReparacion
    @ReparacionID int
as
begin
    delete from Reparaciones
    where ReparacionID = @ReparacionID
end
GO
