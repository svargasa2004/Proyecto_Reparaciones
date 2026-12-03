use Proyecto_Reparaciones
GO

create or alter procedure sp_ConsultarTecnicos
as
begin
    select TecnicoID, Nombre, Especialidad
    from Tecnicos
    order by TecnicoID
end
GO

-- Usa el ID libre mas bajo (si se borro el 1, el siguiente toma el 1)
create or alter procedure sp_InsertarTecnico
    @Nombre varchar(50),
    @Especialidad varchar(50)
as
begin
    declare @id int;

    if not exists (select 1 from Tecnicos where TecnicoID = 1)
        set @id = 1;
    else
        select @id = min(TecnicoID) + 1 from Tecnicos t
        where not exists (select 1 from Tecnicos t2 where t2.TecnicoID = t.TecnicoID + 1);

    set identity_insert Tecnicos on;
    insert into Tecnicos (TecnicoID, Nombre, Especialidad)
    values (@id, @Nombre, @Especialidad);
    set identity_insert Tecnicos off;
end
GO

create or alter procedure sp_ModificarTecnico
    @TecnicoID int,
    @Nombre varchar(50),
    @Especialidad varchar(50)
as
begin
    update Tecnicos
    set Nombre = @Nombre,
        Especialidad = @Especialidad
    where TecnicoID = @TecnicoID
end
GO

create or alter procedure sp_BorrarTecnico
    @TecnicoID int
as
begin
    delete from Tecnicos
    where TecnicoID = @TecnicoID
end
GO
