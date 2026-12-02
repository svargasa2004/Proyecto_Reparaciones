use Proyecto_Reparaciones
GO

if object_id('Asignaciones', 'U') is not null
    drop table Asignaciones
GO

create table Asignaciones
(
   AsignacionID int identity(1,1) primary key,
   ReparacionID int not null foreign key references Reparaciones(ReparacionID),
   TecnicoID int not null foreign key references Tecnicos(TecnicoID),
   FechaAsignacion date not null
)
GO

create or alter procedure sp_ConsultarAsignaciones
as
begin
    select
        a.AsignacionID,
        a.ReparacionID,
        a.TecnicoID,
        t.Nombre as Tecnico,
        a.FechaAsignacion
    from Asignaciones a
    inner join Tecnicos t on a.TecnicoID = t.TecnicoID
    order by a.AsignacionID
end
GO

create or alter procedure sp_InsertarAsignacion
    @ReparacionID int,
    @TecnicoID int,
    @FechaAsignacion date
as
begin
    insert into Asignaciones (ReparacionID, TecnicoID, FechaAsignacion)
    values (@ReparacionID, @TecnicoID, @FechaAsignacion)
end
GO

create or alter procedure sp_ModificarAsignacion
    @AsignacionID int,
    @ReparacionID int,
    @TecnicoID int,
    @FechaAsignacion date
as
begin
    update Asignaciones
    set ReparacionID = @ReparacionID,
        TecnicoID = @TecnicoID,
        FechaAsignacion = @FechaAsignacion
    where AsignacionID = @AsignacionID
end
GO

create or alter procedure sp_BorrarAsignacion
    @AsignacionID int
as
begin
    delete from Asignaciones
    where AsignacionID = @AsignacionID
end
GO
