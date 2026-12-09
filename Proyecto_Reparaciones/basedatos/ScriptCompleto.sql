-- =====================================================================
-- SCRIPT COMPLETO - Proyecto_Reparaciones
-- Ejecutar completo con F5 en SQL Server Management Studio.
-- ATENCION: borra y vuelve a crear las tablas (se pierden los datos),
-- excepto CuentasAcceso, que se conserva.
-- =====================================================================


-- ---------------------------------------------------------------------
-- basedatos.txt
-- ---------------------------------------------------------------------
-- Base de datos Proyecto_Reparaciones
-----------------------------------------------------------------------------

if db_id('Proyecto_Reparaciones') is null
    create database Proyecto_Reparaciones   
GO

use Proyecto_Reparaciones
GO


drop table if exists Asignaciones
drop table if exists DetallesReparacion
drop table if exists Reparaciones
drop table if exists Equipos
drop table if exists Tecnicos
drop table if exists Usuarios
GO

create table Usuarios
(
   UsuarioID int identity(1,1) primary key,
   Nombre varchar(50) not null,
   CorreoElectronico varchar(100) not null,
   Telefono varchar(20) null
)
GO

create table Equipos
(
   EquipoID int identity(1,1) primary key,
   TipoEquipo varchar(50) not null,
   Modelo varchar(50) not null,
   UsuarioID int not null foreign key references Usuarios(UsuarioID)
)
GO

create table Tecnicos
(
   TecnicoID int identity(1,1) primary key,
   Nombre varchar(50) not null,
   Especialidad varchar(50) not null
)
GO

create table Reparaciones
(
   ReparacionID int identity(1,1) primary key,
   EquipoID int not null foreign key references Equipos(EquipoID),
   TecnicoID int not null foreign key references Tecnicos(TecnicoID),
   FechaSolicitud date not null,
   Estado varchar(20) not null  -- Pendiente, En proceso, Terminada
)
GO

create table DetallesReparacion
(
   DetalleID int identity(1,1) primary key,
   ReparacionID int not null foreign key references Reparaciones(ReparacionID),
   Descripcion varchar(200) not null,
   FechaInicio date not null,
   FechaFin date null
)
GO

select * from Usuarios
select * from Equipos
select * from Tecnicos
select * from Reparaciones
select * from DetallesReparacion
GO


-- ---------------------------------------------------------------------
-- Asignaciones.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- Usuarios.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- Equipos.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- Tecnicos.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- Reparaciones.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- DetallesReparacion.sql
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- CuentasAcceso.sql
-- ---------------------------------------------------------------------
USE Proyecto_Reparaciones
GO

-- Crear tabla de cuentas de acceso

IF OBJECT_ID('dbo.CuentasAcceso', 'U') IS NULL
BEGIN
    CREATE TABLE CuentasAcceso
    (
        CuentaID INT IDENTITY(1,1) PRIMARY KEY,
        NombreUsuario VARCHAR(50) NOT NULL UNIQUE,
        ContrasenaHash VARCHAR(255) NOT NULL,
        Activo BIT NOT NULL DEFAULT 1
    )
END
GO

-- Consultar cuenta de acceso

CREATE OR ALTER PROCEDURE sp_ConsultarCuentaAcceso
    @NombreUsuario VARCHAR(50)
AS
BEGIN
    SELECT CuentaID, NombreUsuario, ContrasenaHash
    FROM CuentasAcceso
    WHERE NombreUsuario = @NombreUsuario
    AND Activo = 1
END
GO

-- Insertar cuenta de acceso

CREATE OR ALTER PROCEDURE sp_InsertarCuentaAcceso
    @NombreUsuario VARCHAR(50),
    @ContrasenaHash VARCHAR(255)
AS
BEGIN
    INSERT INTO CuentasAcceso (NombreUsuario, ContrasenaHash)
    VALUES (@NombreUsuario, @ContrasenaHash)
END
GO


-- ---------------------------------------------------------------------
-- Cuenta de prueba para el Login: usuario admin / contrasena Admin123*
-- ---------------------------------------------------------------------
if not exists (select 1 from CuentasAcceso where NombreUsuario = 'admin')
    insert into CuentasAcceso (NombreUsuario, ContrasenaHash)
    values ('admin', '5AjywunuqvqMdNblYGQVhQ==:pwzrNLf9/Lp4VlAcZXi8KJh1C34AmYbJvd6fGggCUpw=')
GO
