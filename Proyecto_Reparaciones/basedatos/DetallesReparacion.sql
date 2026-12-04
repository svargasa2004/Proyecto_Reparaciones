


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