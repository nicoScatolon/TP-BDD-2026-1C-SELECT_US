USE [GD1C2026]
GO

-- =========================================================================================
-- ZONA DE LIMPIEZA (DROP IF EXISTS)
-- El orden es estrictamente desde las tablas hijas hacia las tablas padre
-- =========================================================================================

-- 1. Tablas N a N y Detalles más profundos
DROP TABLE IF EXISTS SELECT_US.Venta_Propuesta;
DROP TABLE IF EXISTS SELECT_US.Reserva_Vuelo;
DROP TABLE IF EXISTS SELECT_US.Reserva_Habitacion;
DROP TABLE IF EXISTS SELECT_US.Reserva_Excursion;
DROP TABLE IF EXISTS SELECT_US.Propuesta_Vuelo;
DROP TABLE IF EXISTS SELECT_US.Propuesta_Habitacion;
DROP TABLE IF EXISTS SELECT_US.Valoracion_Aspecto;

-- 2. Transaccionales
DROP TABLE IF EXISTS SELECT_US.Encuesta;
DROP TABLE IF EXISTS SELECT_US.Venta;
DROP TABLE IF EXISTS SELECT_US.Propuesta;
DROP TABLE IF EXISTS SELECT_US.Detalle_Solicitud;
DROP TABLE IF EXISTS SELECT_US.Solicitud;

-- 3. Entidades Principales y Servicios
DROP TABLE IF EXISTS SELECT_US.Vuelo;
DROP TABLE IF EXISTS SELECT_US.Habitacion;
DROP TABLE IF EXISTS SELECT_US.Excursion;
DROP TABLE IF EXISTS SELECT_US.Cliente;
DROP TABLE IF EXISTS SELECT_US.Agente;
DROP TABLE IF EXISTS SELECT_US.Agencia;

-- 4. Intermedias (Dependen de las maestras)
DROP TABLE IF EXISTS SELECT_US.Hospedaje;
DROP TABLE IF EXISTS SELECT_US.Aerolinea;
DROP TABLE IF EXISTS SELECT_US.Aeropuerto;
DROP TABLE IF EXISTS SELECT_US.Domicilio;
DROP TABLE IF EXISTS SELECT_US.Localidad;
DROP TABLE IF EXISTS SELECT_US.Ciudad; 

-- 5. Fuertes (No dependen de nadie)
DROP TABLE IF EXISTS SELECT_US.Estado_Propuesta;
DROP TABLE IF EXISTS SELECT_US.Proveedor;
DROP TABLE IF EXISTS SELECT_US.Alianza;
DROP TABLE IF EXISTS SELECT_US.Pais;
DROP TABLE IF EXISTS SELECT_US.Aspecto;
DROP TABLE IF EXISTS SELECT_US.Medio_Pago;
DROP TABLE IF EXISTS SELECT_US.Canal_Venta;
DROP TABLE IF EXISTS SELECT_US.Provincia;

-- 6. Borramos los Stored Procedures 
DROP PROCEDURE IF EXISTS SELECT_US.migrar_provincias;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_paises;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_ciudades;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_canales_venta;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_medios_pago;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_aspectos;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_alianzas;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_proveedores;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_estados_propuesta;

DROP PROCEDURE IF EXISTS SELECT_US.migrar_localidades;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_domicilios;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_aeropuertos;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_aerolineas;

DROP PROCEDURE IF EXISTS SELECT_US.migrar_agencias;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_clientes;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_agentes;

DROP PROCEDURE IF EXISTS SELECT_US.migrar_vuelos;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_hospedajes;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_habitaciones; 
DROP PROCEDURE IF EXISTS SELECT_US.migrar_excursiones;

DROP PROCEDURE IF EXISTS SELECT_US.migrar_solicitudes;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_detalle_solicitudes; 
DROP PROCEDURE IF EXISTS SELECT_US.migrar_propuestas;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_ventas;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_venta_propuesta; 

DROP PROCEDURE IF EXISTS SELECT_US.migrar_reservas_vuelos;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_reservas_habitaciones;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_reservas_excursiones;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_propuesta_vuelo;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_propuesta_habitacion;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_encuestas;
DROP PROCEDURE IF EXISTS SELECT_US.migrar_valoracion_aspecto;

-- 7. Finalmente, borramos el esquema
DROP SCHEMA IF EXISTS SELECT_US;
GO
-- =========================================================================================
-- PARTE 1: CREACIÓN DEL ESQUEMA Y TABLAS (DDL)
-- =========================================================================================

CREATE SCHEMA SELECT_US;
GO

-- ---------------------------------------------------------
-- 1. Tablas Maestras (Catálogos sin dependencias)
-- ---------------------------------------------------------
CREATE TABLE SELECT_US.Provincia (
    id_provincia BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Canal_Venta (
    id_canal_venta BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Medio_Pago (
    id_medio_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Aspecto (
    id_aspecto BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Pais (
    id_pais BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Ciudad (
    id_ciudad BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL,
    id_pais BIGINT
);

CREATE TABLE SELECT_US.Alianza (
    id_alianza BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

CREATE TABLE SELECT_US.Proveedor (
    id_proveedor BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255),
    mail NVARCHAR(255),
    telefono NVARCHAR(255)
);

CREATE TABLE SELECT_US.Estado_Propuesta (
    id_estado BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL
);

-- ---------------------------------------------------------
-- 2. Tablas Intermedias (Dependencias simples)
-- ---------------------------------------------------------
CREATE TABLE SELECT_US.Localidad (
    id_localidad BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255) NOT NULL,
    id_provincia BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Domicilio (
    id_domicilio BIGINT IDENTITY(1,1) PRIMARY KEY,
    direccion NVARCHAR(255),
    id_localidad BIGINT
);

CREATE TABLE SELECT_US.Aeropuerto (
    id_aeropuerto BIGINT IDENTITY(1,1) PRIMARY KEY,
    codigo NVARCHAR(10),
    descripcion NVARCHAR(200),
    id_ciudad BIGINT NOT NULL,
    id_pais BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Aerolinea (
    id_aerolinea BIGINT IDENTITY(1,1) PRIMARY KEY,
    codigo NVARCHAR(255),
    nombre NVARCHAR(255),
    id_pais BIGINT NOT NULL,
    id_alianza BIGINT -- Puede ser NULL si no tiene
);

CREATE TABLE SELECT_US.Hospedaje (
    id_hospedaje BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255),
    check_in NVARCHAR(50),
    check_out NVARCHAR(50),
    incluye_desayuno BIT,
    id_domicilio BIGINT NOT NULL,
    id_ciudad BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Habitacion (
    id_habitacion BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre_habitacion NVARCHAR(255),
    descripcion NVARCHAR(MAX),
    precio_habitacion DECIMAL(18,2),
    id_hospedaje BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Excursion (
    id_excursion BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(255),
    descripcion NVARCHAR(MAX),
    horario NVARCHAR(50),
    duracion INT,
    precio DECIMAL(18,2),
    id_proveedor BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Venta_Propuesta (
    id_venta BIGINT NOT NULL,
    id_propuesta BIGINT NOT NULL,
    PRIMARY KEY (id_venta, id_propuesta)
);

-- ---------------------------------------------------------
-- 3. Entidades Principales
-- ---------------------------------------------------------
CREATE TABLE SELECT_US.Agencia (
    id_agencia BIGINT PRIMARY KEY, -- Viene de Maestra, no es identity
    telefono NVARCHAR(255),
    mail NVARCHAR(255),
    id_domicilio BIGINT
);

CREATE TABLE SELECT_US.Agente (
    legajo BIGINT PRIMARY KEY, -- Viene de Maestra
    nombre NVARCHAR(255),
    apellido NVARCHAR(255),
    dni NVARCHAR(255),
    telefono NVARCHAR(255),
    mail NVARCHAR(255),
    fecha_nac DATE,
    id_agencia BIGINT,
    id_domicilio BIGINT
);

CREATE TABLE SELECT_US.Cliente (
    id_cliente BIGINT IDENTITY(1,1) PRIMARY KEY,
    dni NVARCHAR(255),
    nombre NVARCHAR(255),
    apellido NVARCHAR(255),
    telefono NVARCHAR(255),
    mail NVARCHAR(255),
    fecha_nac DATE,
    id_domicilio BIGINT
);

CREATE TABLE SELECT_US.Vuelo (
    id_vuelo BIGINT IDENTITY(1,1) PRIMARY KEY,
    fecha_salida DATE,
    horario_salida NVARCHAR(50),
    fecha_llegada DATE,
    horario_llegada NVARCHAR(50),
    duracion INT,
    precio DECIMAL(18,2),
    incluye_carry BIT,
    incluye_valija BIT,
    id_aeropuerto_salida BIGINT NOT NULL,
    id_aeropuerto_llegada BIGINT NOT NULL,
    id_aerolinea BIGINT NOT NULL
);

-- ---------------------------------------------------------
-- 4. Tablas Transaccionales
-- ---------------------------------------------------------
CREATE TABLE SELECT_US.Solicitud (
    id_solicitud BIGINT PRIMARY KEY,
    fecha_sol DATE,
    fecha_inicio_t DATE,
    fecha_fin_t DATE,
    cant_pasajeros INT,
    observaciones NVARCHAR(MAX),
    presupuesto_estimado DECIMAL(18,2),
    id_cliente BIGINT NOT NULL,
    id_agente BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Detalle_Solicitud (
    id_detalle BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_ciudad BIGINT NOT NULL,
    cant_dias INT,
    observaciones NVARCHAR(MAX),
    id_solicitud BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Propuesta (
    id_propuesta BIGINT PRIMARY KEY,
    fecha_emision DATE,
    vigencia_hasta DATE,
    fecha_desde DATE,
    fecha_hasta DATE,
    subtotal DECIMAL(18,2),
    descuento DECIMAL(18,2),
    importe_total DECIMAL(18,2),
    id_estado BIGINT NOT NULL,
    id_solicitud BIGINT NOT NULL,
    id_agente BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Venta (
    id_venta BIGINT PRIMARY KEY,
    fecha DATE,
    subtotal DECIMAL(18,2),
    descuento DECIMAL(18,2),
    importe_total DECIMAL(18,2),
    id_cliente BIGINT NOT NULL,
    -- id_propuesta BIGINT, -- Puede ser nulo si es venta directa
    -- No deberia existir
    id_canal_venta BIGINT NOT NULL,
    id_medio_pago BIGINT NOT NULL
);

-- Tablas de Reservas/Propuestas Detalle (Relaciones N a N)
CREATE TABLE SELECT_US.Reserva_Vuelo (
    cod_reserva NVARCHAR(255) PRIMARY KEY,
    cantidad INT,
    precio_unitario DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    id_venta BIGINT NOT NULL,
    id_vuelo BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Reserva_Habitacion (
    cod_reserva NVARCHAR(255) PRIMARY KEY,
    fecha_desde DATE,
    fecha_hasta DATE,
    cantidad INT,
    precio_unitario DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    id_venta BIGINT NOT NULL,
    id_habitacion BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Reserva_Excursion (
    cod_reserva NVARCHAR(255) PRIMARY KEY,
    fecha_reserva DATE,
    cantidad INT,
    precio_unitario DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    id_venta BIGINT NOT NULL,
    id_excursion BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Propuesta_Vuelo (
    id_propuesta BIGINT NOT NULL,
    id_vuelo BIGINT NOT NULL,
    cantidad INT,
    precio_unitario DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    PRIMARY KEY (id_propuesta, id_vuelo)
);

CREATE TABLE SELECT_US.Propuesta_Habitacion (
    id_propuesta BIGINT NOT NULL,
    id_habitacion BIGINT NOT NULL,
    fecha_desde DATE,
    fecha_hasta DATE,
    cantidad INT,
    precio_unitario DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    PRIMARY KEY (id_propuesta, id_habitacion)
);

CREATE TABLE SELECT_US.Encuesta (
    id_encuesta BIGINT PRIMARY KEY,
    fecha_realizacion DATE,
    comentarios NVARCHAR(MAX),
    id_cliente BIGINT NOT NULL,
    id_agente BIGINT NOT NULL
);

CREATE TABLE SELECT_US.Valoracion_Aspecto (
    id_encuesta BIGINT NOT NULL,
    id_aspecto BIGINT NOT NULL,
    puntaje INT,
    PRIMARY KEY (id_encuesta, id_aspecto)
);

-- =========================================================================================
-- CREACIÓN DE CLAVES FORÁNEAS (ALTER TABLES)
-- =========================================================================================
ALTER TABLE SELECT_US.Ciudad ADD CONSTRAINT FK_Ciu_Pais FOREIGN KEY (id_pais) REFERENCES SELECT_US.Pais(id_pais);
ALTER TABLE SELECT_US.Localidad ADD CONSTRAINT FK_Loc_Prov FOREIGN KEY (id_provincia) REFERENCES SELECT_US.Provincia(id_provincia);
ALTER TABLE SELECT_US.Domicilio ADD CONSTRAINT FK_Dom_Loc FOREIGN KEY (id_localidad) REFERENCES SELECT_US.Localidad(id_localidad);
ALTER TABLE SELECT_US.Aeropuerto ADD CONSTRAINT FK_Aero_Pais FOREIGN KEY (id_pais) REFERENCES SELECT_US.Pais(id_pais);
ALTER TABLE SELECT_US.Aeropuerto ADD CONSTRAINT FK_Aero_Ciudad FOREIGN KEY (id_ciudad) REFERENCES SELECT_US.Ciudad(id_ciudad);
ALTER TABLE SELECT_US.Aerolinea ADD CONSTRAINT FK_AeroLin_Pais FOREIGN KEY (id_pais) REFERENCES SELECT_US.Pais(id_pais);
ALTER TABLE SELECT_US.Aerolinea ADD CONSTRAINT FK_AeroLin_Alianza FOREIGN KEY (id_alianza) REFERENCES SELECT_US.Alianza(id_alianza);
ALTER TABLE SELECT_US.Hospedaje ADD CONSTRAINT FK_Hosp_Ciudad FOREIGN KEY (id_ciudad) REFERENCES SELECT_US.Ciudad(id_ciudad);
ALTER TABLE SELECT_US.Hospedaje ADD CONSTRAINT FK_Hosp_Dom FOREIGN KEY (id_domicilio) REFERENCES SELECT_US.Domicilio(id_domicilio);
ALTER TABLE SELECT_US.Habitacion ADD CONSTRAINT FK_Hab_Hosp FOREIGN KEY (id_hospedaje) REFERENCES SELECT_US.Hospedaje(id_hospedaje);
ALTER TABLE SELECT_US.Excursion ADD CONSTRAINT FK_Exc_Prov FOREIGN KEY (id_proveedor) REFERENCES SELECT_US.Proveedor(id_proveedor);
ALTER TABLE SELECT_US.Agencia ADD CONSTRAINT FK_Agencia_Dom FOREIGN KEY (id_domicilio) REFERENCES SELECT_US.Domicilio(id_domicilio);
ALTER TABLE SELECT_US.Agente ADD CONSTRAINT FK_Agente_Agencia FOREIGN KEY (id_agencia) REFERENCES SELECT_US.Agencia(id_agencia);
ALTER TABLE SELECT_US.Agente ADD CONSTRAINT FK_Agente_Dom FOREIGN KEY (id_domicilio) REFERENCES SELECT_US.Domicilio(id_domicilio);
ALTER TABLE SELECT_US.Cliente ADD CONSTRAINT FK_Cli_Dom FOREIGN KEY (id_domicilio) REFERENCES SELECT_US.Domicilio(id_domicilio);
ALTER TABLE SELECT_US.Vuelo ADD CONSTRAINT FK_Vuelo_AeroSalida FOREIGN KEY (id_aeropuerto_salida) REFERENCES SELECT_US.Aeropuerto(id_aeropuerto);
ALTER TABLE SELECT_US.Vuelo ADD CONSTRAINT FK_Vuelo_AeroLlegada FOREIGN KEY (id_aeropuerto_llegada) REFERENCES SELECT_US.Aeropuerto(id_aeropuerto);
ALTER TABLE SELECT_US.Vuelo ADD CONSTRAINT FK_Vuelo_AeroLin FOREIGN KEY (id_aerolinea) REFERENCES SELECT_US.Aerolinea(id_aerolinea);
ALTER TABLE SELECT_US.Solicitud ADD CONSTRAINT FK_Sol_Cli FOREIGN KEY (id_cliente) REFERENCES SELECT_US.Cliente(id_cliente);
ALTER TABLE SELECT_US.Solicitud ADD CONSTRAINT FK_Sol_Agt FOREIGN KEY (id_agente) REFERENCES SELECT_US.Agente(legajo);
ALTER TABLE SELECT_US.Detalle_Solicitud ADD CONSTRAINT FK_DetSol_Sol FOREIGN KEY (id_solicitud) REFERENCES SELECT_US.Solicitud(id_solicitud);
ALTER TABLE SELECT_US.Detalle_Solicitud ADD CONSTRAINT FK_DetSol_Ciudad FOREIGN KEY (id_ciudad) REFERENCES SELECT_US.Ciudad(id_ciudad);
ALTER TABLE SELECT_US.Propuesta ADD CONSTRAINT FK_Prop_Sol FOREIGN KEY (id_solicitud) REFERENCES SELECT_US.Solicitud(id_solicitud);
ALTER TABLE SELECT_US.Propuesta ADD CONSTRAINT FK_Prop_Agt FOREIGN KEY (id_agente) REFERENCES SELECT_US.Agente(legajo);
ALTER TABLE SELECT_US.Propuesta ADD CONSTRAINT FK_Prop_Estado FOREIGN KEY (id_estado) REFERENCES SELECT_US.Estado_Propuesta(id_estado);
ALTER TABLE SELECT_US.Venta_Propuesta ADD CONSTRAINT FK_VP_Venta FOREIGN KEY (id_venta) REFERENCES SELECT_US.Venta(id_venta);
ALTER TABLE SELECT_US.Venta_Propuesta ADD CONSTRAINT FK_VP_Prop FOREIGN KEY (id_propuesta) REFERENCES SELECT_US.Propuesta(id_propuesta);
ALTER TABLE SELECT_US.Venta ADD CONSTRAINT FK_Ven_Cli FOREIGN KEY (id_cliente) REFERENCES SELECT_US.Cliente(id_cliente);
ALTER TABLE SELECT_US.Venta ADD CONSTRAINT FK_Ven_Canal FOREIGN KEY (id_canal_venta) REFERENCES SELECT_US.Canal_Venta(id_canal_venta);
ALTER TABLE SELECT_US.Venta ADD CONSTRAINT FK_Ven_Medio FOREIGN KEY (id_medio_pago) REFERENCES SELECT_US.Medio_Pago(id_medio_pago);
ALTER TABLE SELECT_US.Reserva_Vuelo ADD CONSTRAINT FK_ResVuelo_Ven FOREIGN KEY (id_venta) REFERENCES SELECT_US.Venta(id_venta);
ALTER TABLE SELECT_US.Reserva_Vuelo ADD CONSTRAINT FK_ResVuelo_Vuelo FOREIGN KEY (id_vuelo) REFERENCES SELECT_US.Vuelo(id_vuelo);
ALTER TABLE SELECT_US.Reserva_Habitacion ADD CONSTRAINT FK_ResHab_Ven FOREIGN KEY (id_venta) REFERENCES SELECT_US.Venta(id_venta);
ALTER TABLE SELECT_US.Reserva_Habitacion ADD CONSTRAINT FK_ResHab_Hab FOREIGN KEY (id_habitacion) REFERENCES SELECT_US.Habitacion(id_habitacion);
ALTER TABLE SELECT_US.Reserva_Excursion ADD CONSTRAINT FK_ResExc_Ven FOREIGN KEY (id_venta) REFERENCES SELECT_US.Venta(id_venta);
ALTER TABLE SELECT_US.Reserva_Excursion ADD CONSTRAINT FK_ResExc_Exc FOREIGN KEY (id_excursion) REFERENCES SELECT_US.Excursion(id_excursion);
ALTER TABLE SELECT_US.Propuesta_Vuelo ADD CONSTRAINT FK_PropVuelo_Prop FOREIGN KEY (id_propuesta) REFERENCES SELECT_US.Propuesta(id_propuesta);
ALTER TABLE SELECT_US.Propuesta_Vuelo ADD CONSTRAINT FK_PropVuelo_Vuelo FOREIGN KEY (id_vuelo) REFERENCES SELECT_US.Vuelo(id_vuelo);
ALTER TABLE SELECT_US.Propuesta_Habitacion ADD CONSTRAINT FK_PropHab_Prop FOREIGN KEY (id_propuesta) REFERENCES SELECT_US.Propuesta(id_propuesta);
ALTER TABLE SELECT_US.Propuesta_Habitacion ADD CONSTRAINT FK_PropHab_Hab FOREIGN KEY (id_habitacion) REFERENCES SELECT_US.Habitacion(id_habitacion);
ALTER TABLE SELECT_US.Encuesta ADD CONSTRAINT FK_Enc_Cli FOREIGN KEY (id_cliente) REFERENCES SELECT_US.Cliente(id_cliente);
ALTER TABLE SELECT_US.Encuesta ADD CONSTRAINT FK_Enc_Agt FOREIGN KEY (id_agente) REFERENCES SELECT_US.Agente(legajo);
ALTER TABLE SELECT_US.Valoracion_Aspecto ADD CONSTRAINT FK_Val_Enc FOREIGN KEY (id_encuesta) REFERENCES SELECT_US.Encuesta(id_encuesta);
ALTER TABLE SELECT_US.Valoracion_Aspecto ADD CONSTRAINT FK_Val_Asp FOREIGN KEY (id_aspecto) REFERENCES SELECT_US.Aspecto(id_aspecto);
GO

-- =========================================================================================
-- PARTE 2: STORED PROCEDURES DE TABLAS MAESTRAS E INTERMEDIAS
-- =========================================================================================

-- ---------------------------------------------------------
-- SPs de Tablas Fuertes (Sin dependencias)
-- ---------------------------------------------------------

CREATE PROCEDURE SELECT_US.migrar_provincias
AS
BEGIN
    INSERT INTO SELECT_US.Provincia (nombre)
    SELECT DISTINCT Agencia_Provincia FROM gd_esquema.Maestra WHERE Agencia_Provincia IS NOT NULL
    UNION
    SELECT DISTINCT Agente_Provincia FROM gd_esquema.Maestra WHERE Agente_Provincia IS NOT NULL
    UNION
    SELECT DISTINCT Cliente_Provincia FROM gd_esquema.Maestra WHERE Cliente_Provincia IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_paises
AS
BEGIN
    INSERT INTO SELECT_US.Pais (nombre)
    SELECT 
        -- Al agruparlos, usamos MAX() para quedarnos con una sola versión del texto
        -- (SQL elegirá una, generalmente la que se cruce primero o por orden alfabético)
        MAX(pais_original) 
    FROM (
        SELECT Aeropuerto_Salida_Pais as pais_original FROM gd_esquema.Maestra WHERE Aeropuerto_Salida_Pais IS NOT NULL
        UNION
        SELECT Aeropuerto_Llegada_Pais as pais_original FROM gd_esquema.Maestra WHERE Aeropuerto_Llegada_Pais IS NOT NULL
        UNION
        SELECT Aerolinea_Pais as pais_original FROM gd_esquema.Maestra WHERE Aerolinea_Pais IS NOT NULL
        UNION
        SELECT Hospedaje_Pais as pais_original FROM gd_esquema.Maestra WHERE Hospedaje_Pais IS NOT NULL
    ) AS paises_unidos
    -- ¡Acá está el truco! Agrupamos ignorando tildes y mayúsculas
    GROUP BY pais_original COLLATE Latin1_General_CI_AI;
END
GO

CREATE PROCEDURE SELECT_US.migrar_canales_venta
AS
BEGIN
    INSERT INTO SELECT_US.Canal_Venta (nombre)
    SELECT DISTINCT Venta_Canal_Venta FROM gd_esquema.Maestra WHERE Venta_Canal_Venta IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_medios_pago
AS
BEGIN
    INSERT INTO SELECT_US.Medio_Pago (nombre)
    SELECT DISTINCT Venta_Medio_Pago FROM gd_esquema.Maestra WHERE Venta_Medio_Pago IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_aspectos
AS
BEGIN
    INSERT INTO SELECT_US.Aspecto (nombre)
    SELECT DISTINCT Aspecto_Aspecto FROM gd_esquema.Maestra WHERE Aspecto_Aspecto IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_alianzas
AS
BEGIN
    INSERT INTO SELECT_US.Alianza (nombre)
    SELECT DISTINCT Aerolinea_Alianza FROM gd_esquema.Maestra WHERE Aerolinea_Alianza IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_proveedores
AS
BEGIN
    INSERT INTO SELECT_US.Proveedor (nombre, mail, telefono)
    SELECT DISTINCT Proveedor_Nombre, Proveedor_Mail, Proveedor_Telefono 
    FROM gd_esquema.Maestra 
    WHERE Proveedor_Nombre IS NOT NULL;
END
GO

-- ---------------------------------------------------------
-- SPs de Tablas Intermedias (Requieren mapear IDs)
-- ---------------------------------------------------------

CREATE PROCEDURE SELECT_US.migrar_localidades
AS
BEGIN
    INSERT INTO SELECT_US.Localidad (nombre, id_provincia)
    SELECT MAX(nombre_loc), MAX(id_provincia)
    FROM (
        SELECT m.Agencia_Localidad as nombre_loc, p.id_provincia 
        FROM gd_esquema.Maestra m 
        left JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agencia_Provincia COLLATE Latin1_General_CI_AI WHERE m.Agencia_Localidad IS NOT NULL
        UNION
        SELECT m.Agente_Localidad as nombre_loc, p.id_provincia 
        FROM gd_esquema.Maestra m 
        left JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agente_Provincia COLLATE Latin1_General_CI_AI WHERE m.Agente_Localidad IS NOT NULL
        UNION
        SELECT m.Cliente_Localidad as nombre_loc, p.id_provincia 
        FROM gd_esquema.Maestra m 
        left JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Cliente_Provincia COLLATE Latin1_General_CI_AI WHERE m.Cliente_Localidad IS NOT NULL
    ) AS locs
    GROUP BY nombre_loc COLLATE Latin1_General_CI_AI, id_provincia;
END
GO

CREATE PROCEDURE SELECT_US.migrar_domicilios
AS
BEGIN
    INSERT INTO SELECT_US.Domicilio (direccion, id_localidad)
    SELECT 
        MAX(direccion),
        id_localidad 
    FROM (
        SELECT m.Agencia_Direccion as direccion, l.id_localidad
        FROM gd_esquema.Maestra m
        LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agencia_Provincia COLLATE Latin1_General_CI_AI
        LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Agencia_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
        WHERE m.Agencia_Direccion IS NOT NULL
        
        UNION
        
        SELECT m.Agente_Direccion as direccion, l.id_localidad
        FROM gd_esquema.Maestra m
        LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agente_Provincia COLLATE Latin1_General_CI_AI
        LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Agente_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
        WHERE m.Agente_Direccion IS NOT NULL
        
        UNION
        
        SELECT m.Cliente_Direccion as direccion, l.id_localidad
        FROM gd_esquema.Maestra m
        LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Cliente_Provincia COLLATE Latin1_General_CI_AI
        LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Cliente_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
        WHERE m.Cliente_Direccion IS NOT NULL

        UNION
        
        -- ¡AGREGAMOS LAS DIRECCIONES DE LOS HOSPEDAJES!
        -- Como el hospedaje no tiene localidad en la Maestra, forzamos un NULL
        SELECT m.Hospedaje_Direccion as direccion, NULL as id_localidad
        FROM gd_esquema.Maestra m
        WHERE m.Hospedaje_Direccion IS NOT NULL
    ) AS doms
    GROUP BY direccion COLLATE Latin1_General_CI_AI, id_localidad;
END
GO
-- ---------------------------------------------------------
-- SPs de Entidades Principales (Clientes, Agentes, Agencias)
-- ---------------------------------------------------------

CREATE PROCEDURE SELECT_US.migrar_agencias
AS
BEGIN
    INSERT INTO SELECT_US.Agencia (id_agencia, telefono, mail, id_domicilio)
    SELECT 
        m.Agencia_Nro_Agencia, 
        MAX(m.Agencia_Telefono), 
        MAX(m.Agencia_Mail), 
        MAX(d.id_domicilio)
    FROM gd_esquema.Maestra m
    LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agencia_Provincia COLLATE Latin1_General_CI_AI
    LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Agencia_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
    LEFT JOIN SELECT_US.Domicilio d ON d.direccion COLLATE Latin1_General_CI_AI = m.Agencia_Direccion COLLATE Latin1_General_CI_AI 
        AND (d.id_localidad = l.id_localidad OR (d.id_localidad IS NULL AND l.id_localidad IS NULL))
    WHERE m.Agencia_Nro_Agencia IS NOT NULL
    GROUP BY m.Agencia_Nro_Agencia;
END
GO

CREATE PROCEDURE SELECT_US.migrar_clientes
AS
BEGIN
    INSERT INTO SELECT_US.Cliente (dni, nombre, apellido, telefono, mail, fecha_nac, id_domicilio)
    SELECT 
        m.Cliente_Dni,
        MAX(m.Cliente_Nombre),
        MAX(m.Cliente_Apellido),
        MAX(m.Cliente_Tel),
        MAX(m.Cliente_Mail),
        MAX(m.Cliente_Fecha_Nac),
        MAX(d.id_domicilio)
    FROM gd_esquema.Maestra m
    LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Cliente_Provincia COLLATE Latin1_General_CI_AI
    LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Cliente_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
    LEFT JOIN SELECT_US.Domicilio d ON d.direccion COLLATE Latin1_General_CI_AI = m.Cliente_Direccion COLLATE Latin1_General_CI_AI AND d.id_localidad = l.id_localidad
    WHERE m.Cliente_Dni IS NOT NULL
    GROUP BY m.Cliente_Dni; 
END
GO

CREATE PROCEDURE SELECT_US.migrar_agentes
AS
BEGIN
    INSERT INTO SELECT_US.Agente (legajo, nombre, apellido, dni, telefono, mail, fecha_nac, id_agencia, id_domicilio)
    SELECT 
        m.Agente_Legajo,
        MAX(m.Agente_Nombre),
        MAX(m.Agente_Apellido),
        MAX(m.Agente_Dni),
        MAX(m.Agente_Telefono),
        MAX(m.Agente_Mail),
        MAX(m.Agente_Fecha_Nac),
        MAX(m.Agencia_Nro_Agencia),
        MAX(d.id_domicilio)
    FROM gd_esquema.Maestra m
    LEFT JOIN SELECT_US.Provincia p ON p.nombre COLLATE Latin1_General_CI_AI = m.Agente_Provincia COLLATE Latin1_General_CI_AI
    LEFT JOIN SELECT_US.Localidad l ON l.nombre COLLATE Latin1_General_CI_AI = m.Agente_Localidad COLLATE Latin1_General_CI_AI AND l.id_provincia = p.id_provincia
    LEFT JOIN SELECT_US.Domicilio d ON d.direccion COLLATE Latin1_General_CI_AI = m.Agente_Direccion COLLATE Latin1_General_CI_AI AND d.id_localidad = l.id_localidad
    WHERE m.Agente_Legajo IS NOT NULL
    GROUP BY m.Agente_Legajo;
END
GO

CREATE PROCEDURE SELECT_US.migrar_venta_propuesta
AS
BEGIN
    INSERT INTO SELECT_US.Venta_Propuesta (id_venta, id_propuesta)
    SELECT DISTINCT Venta_Nro_Venta, Propuesta_Nro_Propuesta
    FROM gd_esquema.Maestra
    WHERE Venta_Nro_Venta IS NOT NULL AND Propuesta_Nro_Propuesta IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_ciudades
AS
BEGIN
    INSERT INTO SELECT_US.Ciudad (nombre, id_pais)
    SELECT 
        MAX(ciudad_original),
        MAX(id_pais)
    FROM (
        SELECT m.Aeropuerto_Salida_Ciudad as ciudad_original, p.id_pais 
        FROM gd_esquema.Maestra m 
        JOIN SELECT_US.Pais p ON p.nombre COLLATE Latin1_General_CI_AI = m.Aeropuerto_Salida_Pais COLLATE Latin1_General_CI_AI
        WHERE m.Aeropuerto_Salida_Ciudad IS NOT NULL
        
        UNION
        
        SELECT m.Aeropuerto_Llegada_Ciudad as ciudad_original, p.id_pais 
        FROM gd_esquema.Maestra m 
        JOIN SELECT_US.Pais p ON p.nombre COLLATE Latin1_General_CI_AI = m.Aeropuerto_Llegada_Pais COLLATE Latin1_General_CI_AI
        WHERE m.Aeropuerto_Llegada_Ciudad IS NOT NULL
        
        UNION
        
        SELECT m.Hospedaje_Ciudad as ciudad_original, p.id_pais 
        FROM gd_esquema.Maestra m 
        JOIN SELECT_US.Pais p ON p.nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Pais COLLATE Latin1_General_CI_AI
        WHERE m.Hospedaje_Ciudad IS NOT NULL
        
        UNION
        
        SELECT m.Detalle_Solicitud_Ciudad as ciudad_original, NULL as id_pais 
        FROM gd_esquema.Maestra m 
        WHERE m.Detalle_Solicitud_Ciudad IS NOT NULL
    ) AS ciudades_unidas
    GROUP BY ciudad_original COLLATE Latin1_General_CI_AI;
END
GO

-- =========================================================================================
-- PARTE 3: STORED PROCEDURES DE SERVICIOS Y TRANSACCIONES
-- =========================================================================================

-- ---------------------------------------------------------
-- 3.1 SPs de Servicios Turísticos
-- ---------------------------------------------------------
CREATE PROCEDURE SELECT_US.migrar_aeropuertos
AS
BEGIN
    INSERT INTO SELECT_US.Aeropuerto (codigo, descripcion, id_ciudad, id_pais)
    SELECT codigo, MAX(descripcion), MAX(id_ciudad), MAX(id_pais)
    FROM (
        SELECT 
            m.Aeropuerto_Salida_Codigo as codigo, 
            m.Aeropuerto_Salida_Descripcion as descripcion, 
            c.id_ciudad, 
            p.id_pais
        FROM gd_esquema.Maestra m 
        JOIN SELECT_US.Pais p ON m.Aeropuerto_Salida_Pais COLLATE Latin1_General_CI_AI = p.nombre COLLATE Latin1_General_CI_AI
        JOIN SELECT_US.Ciudad c ON m.Aeropuerto_Salida_Ciudad COLLATE Latin1_General_CI_AI = c.nombre COLLATE Latin1_General_CI_AI
        WHERE m.Aeropuerto_Salida_Codigo IS NOT NULL
        UNION
        SELECT 
            m.Aeropuerto_Llegada_Codigo as codigo, 
            m.Aeropuerto_Llegada_Descripcion as descripcion, 
            c.id_ciudad, 
            p.id_pais
        FROM gd_esquema.Maestra m 
        JOIN SELECT_US.Pais p ON m.Aeropuerto_Llegada_Pais COLLATE Latin1_General_CI_AI = p.nombre COLLATE Latin1_General_CI_AI
        JOIN SELECT_US.Ciudad c ON m.Aeropuerto_Llegada_Ciudad COLLATE Latin1_General_CI_AI = c.nombre COLLATE Latin1_General_CI_AI
        WHERE m.Aeropuerto_Llegada_Codigo IS NOT NULL
    ) AS aeropuertos_unidos
    GROUP BY codigo;
END
GO

CREATE PROCEDURE SELECT_US.migrar_aerolineas
AS
BEGIN
    INSERT INTO SELECT_US.Aerolinea (codigo, nombre, id_pais, id_alianza)
    SELECT 
        m.Aerolinea_Codigo, 
        MAX(m.Aerolinea_Nombre), 
        MAX(p.id_pais), 
        MAX(a.id_alianza) 
    FROM gd_esquema.Maestra m
    -- JOIN normal para País (asumimos que todas las aerolíneas tienen país)
    JOIN SELECT_US.Pais p 
        ON m.Aerolinea_Pais COLLATE Latin1_General_CI_AI = p.nombre COLLATE Latin1_General_CI_AI
    -- LEFT JOIN para Alianza (porque puede ser NULL y no queremos perder la aerolínea)
    LEFT JOIN SELECT_US.Alianza a 
        ON m.Aerolinea_Alianza COLLATE Latin1_General_CI_AI = a.nombre COLLATE Latin1_General_CI_AI
    WHERE m.Aerolinea_Codigo IS NOT NULL
    GROUP BY m.Aerolinea_Codigo; -- Agrupamos por el código de la aerolínea
END
GO

CREATE PROCEDURE SELECT_US.migrar_vuelos
AS
BEGIN
    -- Asumimos que la combinación de fechas, aeropuertos y aerolínea hace único al vuelo
    INSERT INTO SELECT_US.Vuelo (fecha_salida, horario_salida, fecha_llegada, horario_llegada, duracion, precio, incluye_carry, incluye_valija, id_aeropuerto_salida, id_aeropuerto_llegada, id_aerolinea)
    SELECT DISTINCT
        m.Vuelo_Fecha_Salida,
        m.Vuelo_Horario_Salida,
        m.Vuelo_Fecha_Llegada,
        m.Vuelo_Horario_Llegada,
        m.Vuelo_Duracion,
        m.Vuelo_Precio,
        m.Vuelo_Incluye_Carry,
        m.Vuelo_Incluye_Valija,
        asal.id_aeropuerto,
        alle.id_aeropuerto,
        al.id_aerolinea
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Aeropuerto asal ON asal.codigo = m.Aeropuerto_Salida_Codigo
    JOIN SELECT_US.Aeropuerto alle ON alle.codigo = m.Aeropuerto_Llegada_Codigo
    JOIN SELECT_US.Aerolinea al ON al.codigo = m.Aerolinea_Codigo
    WHERE m.Vuelo_Fecha_Salida IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_habitaciones
AS
BEGIN
    INSERT INTO SELECT_US.Habitacion (nombre_habitacion, descripcion, precio_habitacion, id_hospedaje)
    SELECT DISTINCT
        m.Habitacion_Nombre,
        CAST(m.Habitacion_Descripcion AS NVARCHAR(MAX)),
        m.Habitacion_Precio_Noche,
        h.id_hospedaje
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Ciudad c ON c.nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI
    JOIN SELECT_US.Hospedaje h ON h.nombre = m.Hospedaje_Nombre AND h.id_ciudad = c.id_ciudad
    WHERE m.Habitacion_Nombre IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_hospedajes
AS
BEGIN
    INSERT INTO SELECT_US.Hospedaje (nombre, check_in, check_out, incluye_desayuno, id_ciudad, id_domicilio)
    SELECT 
        m.Hospedaje_Nombre,
        MAX(m.Hospedaje_Check_In),
        MAX(m.Hospedaje_Check_Out),
        CAST(MAX(CAST(m.Hospedaje_Incluye_Desayuno AS INT)) AS BIT), 
        c.id_ciudad,
        MAX(d.id_domicilio)
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Ciudad c ON c.nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI
    JOIN SELECT_US.Domicilio d ON d.direccion COLLATE Latin1_General_CI_AI = m.Hospedaje_Direccion COLLATE Latin1_General_CI_AI 
        AND d.id_localidad IS NULL
    WHERE m.Hospedaje_Nombre IS NOT NULL
    GROUP BY m.Hospedaje_Nombre, c.id_ciudad;
END
GO

CREATE PROCEDURE SELECT_US.migrar_excursiones
AS
BEGIN
    INSERT INTO SELECT_US.Excursion (nombre, descripcion, horario, duracion, precio, id_proveedor)
    SELECT DISTINCT
        m.Excursion_Nombre,
        m.Excursion_Descripcion,
        m.Excursion_Horario,
        m.Excursion_Duracion,
        m.Excursion_Precio,
        p.id_proveedor
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Proveedor p ON p.nombre = m.Proveedor_Nombre
    WHERE m.Excursion_Nombre IS NOT NULL;
END
GO

-- ---------------------------------------------------------
-- 3.2 SPs de Transacciones y Reservas (Las más pesadas)
-- ---------------------------------------------------------

CREATE PROCEDURE SELECT_US.migrar_propuestas
AS
BEGIN
    INSERT INTO SELECT_US.Propuesta (
        id_propuesta, fecha_emision, vigencia_hasta, fecha_desde, fecha_hasta, 
        subtotal, descuento, importe_total, id_estado, id_solicitud, id_agente
    )
    SELECT DISTINCT
        m.Propuesta_Nro_Propuesta,
        m.Propuesta_Fecha_Emision,
        m.Propuesta_Vigencia_Hasta,
        m.Propuesta_Fecha_Desde,
        m.Propuesta_Fecha_Hasta,
        m.Propuesta_Subtotal,
        m.Propuesta_Descuento,
        m.Propuesta_Importe_Total,
        ep.id_estado,
        m.Solicitud_Nro_Solicitud,
        m.Agente_Legajo
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Estado_Propuesta ep ON ep.nombre = m.Propuesta_Estado
    WHERE m.Propuesta_Nro_Propuesta IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_solicitudes
AS
BEGIN
    INSERT INTO SELECT_US.Solicitud (id_solicitud, fecha_sol, fecha_inicio_t, fecha_fin_t, cant_pasajeros, observaciones, presupuesto_estimado, id_cliente, id_agente)
    SELECT DISTINCT
        m.Solicitud_Nro_Solicitud,
        m.Solicitud_Fecha_Solicitud,
        m.Solicitud_Fecha_Inicio_Tentativa,
        m.Solicitud_Fecha_Fin_Tentativa,
        m.Solicitud_Cant_Pax,
        CAST(m.Solicitud_Observaciones AS NVARCHAR(MAX)),
        m.Solicitud_Presupuesto_Estimado,
        c.id_cliente,
        a.legajo
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Cliente c ON c.dni = m.Cliente_Dni
    JOIN SELECT_US.Agente a ON a.legajo = m.Agente_Legajo
    WHERE m.Solicitud_Nro_Solicitud IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_detalle_solicitudes
AS
BEGIN
    INSERT INTO SELECT_US.Detalle_Solicitud (id_ciudad, cant_dias, observaciones, id_solicitud)
    SELECT DISTINCT
        c.id_ciudad,
        m.Detalle_Solicitud_Cant_Dias_Aprox,
        CAST(m.Detalle_Solicitud_Observaciones AS NVARCHAR(MAX)),
        m.Solicitud_Nro_Solicitud
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Ciudad c ON c.nombre COLLATE Latin1_General_CI_AI = m.Detalle_Solicitud_Ciudad COLLATE Latin1_General_CI_AI
    WHERE m.Detalle_Solicitud_Ciudad IS NOT NULL; 
END
GO

CREATE PROCEDURE SELECT_US.migrar_ventas
AS
BEGIN
    INSERT INTO SELECT_US.Venta (id_venta, fecha, subtotal, descuento, importe_total, id_cliente, id_canal_venta, id_medio_pago)
    SELECT DISTINCT
        m.Venta_Nro_Venta,
        m.Venta_Fecha_Venta,
        m.Venta_Subtotal,
        m.Venta_Descuento,
        m.Venta_Importe_Total,
        c.id_cliente,
        cv.id_canal_venta,
        mp.id_medio_pago
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Cliente c ON c.dni = m.Cliente_Dni
    JOIN SELECT_US.Canal_Venta cv ON cv.nombre = m.Venta_Canal_Venta
    JOIN SELECT_US.Medio_Pago mp ON mp.nombre = m.Venta_Medio_Pago
    WHERE m.Venta_Nro_Venta IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_reservas_vuelos
AS
BEGIN
    INSERT INTO SELECT_US.Reserva_Vuelo (cod_reserva, cantidad, precio_unitario, subtotal, id_venta, id_vuelo)
    SELECT DISTINCT
        m.Detalle_Venta_Vuelo_Cod_Reserva,
        m.Detalle_Venta_Vuelo_Cantidad_Pasajes,
        m.Detalle_Venta_Vuelo_Precio_Unitario,
        m.Detalle_Venta_Vuelo_Subtotal,
        m.Venta_Nro_Venta,
        v.id_vuelo
    FROM gd_esquema.Maestra m
    -- Hacemos JOIN con vuelo usando los datos que lo identifican
    JOIN SELECT_US.Vuelo v ON 
        v.fecha_salida = m.Vuelo_Fecha_Salida 
        AND v.horario_salida = m.Vuelo_Horario_Salida
        AND v.precio = m.Vuelo_Precio
    WHERE m.Detalle_Venta_Vuelo_Cod_Reserva IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_reservas_habitaciones
AS
BEGIN
    INSERT INTO SELECT_US.Reserva_Habitacion (cod_reserva, cantidad, precio_unitario, subtotal, id_venta, id_habitacion, fecha_desde, fecha_hasta)
    SELECT DISTINCT
        m.Detalle_Venta_Hospedaje_Cod_Reserva,
        m.Detalle_Venta_Hospedaje_Cantidad,
        m.Detalle_Venta_Hospedaje_Precio_Unitario,
        m.Detalle_Venta_Hospedaje_Subtotal,
        m.Venta_Nro_Venta,
        h.id_habitacion,
        m.Detalle_Venta_Hospedaje_Fecha_Desde,
        m.Detalle_Venta_Hospedaje_Fecha_Hasta
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Ciudad c ON c.nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI
    JOIN SELECT_US.Hospedaje hosp ON hosp.nombre = m.Hospedaje_Nombre AND hosp.id_ciudad = c.id_ciudad
    JOIN SELECT_US.Habitacion h ON h.nombre_habitacion = m.Habitacion_Nombre AND h.id_hospedaje = hosp.id_hospedaje
    WHERE m.Detalle_Venta_Hospedaje_Cod_Reserva IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_reservas_excursiones
AS
BEGIN
    INSERT INTO SELECT_US.Reserva_Excursion (cod_reserva, cantidad, precio_unitario, subtotal, fecha_reserva, id_venta, id_excursion)
    SELECT DISTINCT
        m.Detalle_Venta_Excursion_Cod_Reserva,
        m.Detalle_Venta_Excursion_Cant, -- Corregido (en la maestra dice Cant)
        m.Detalle_Venta_Excursion_Precio_Unitario,
        m.Detalle_Venta_Excursion_Subtotal,
        m.Detalle_Venta_Excursion_Fecha_Reserva,
        m.Venta_Nro_Venta,
        e.id_excursion
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Proveedor p ON p.nombre = m.Proveedor_Nombre
    JOIN SELECT_US.Excursion e ON e.nombre = m.Excursion_Nombre AND e.id_proveedor = p.id_proveedor
    WHERE m.Detalle_Venta_Excursion_Cod_Reserva IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_propuesta_vuelo
AS
BEGIN
    INSERT INTO SELECT_US.Propuesta_Vuelo (id_propuesta, id_vuelo, cantidad, precio_unitario, subtotal)
    SELECT DISTINCT
        m.Propuesta_Nro_Propuesta,
        v.id_vuelo,
        m.Detalle_Propuesta_Vuelo_Cant_Pasajes,
        m.Detalle_Propuesta_Vuelo_Precio,
        m.Detalle_Propuesta_Vuelo_Subtotal
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Vuelo v ON 
        v.fecha_salida = m.Vuelo_Fecha_Salida 
        AND v.horario_salida = m.Vuelo_Horario_Salida
        AND v.precio = m.Vuelo_Precio
    WHERE m.Detalle_Propuesta_Vuelo_Cant_Pasajes IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_propuesta_habitacion
AS
BEGIN
    INSERT INTO SELECT_US.Propuesta_Habitacion (id_propuesta, id_habitacion, fecha_desde, fecha_hasta, cantidad, precio_unitario, subtotal)
    SELECT DISTINCT
        m.Propuesta_Nro_Propuesta,
        h.id_habitacion,
        m.Detalle_Propuesta_Hospedaje_Fecha_Desde,
        m.Detalle_Propuesta_Hospedaje_Fecha_Hasta,
        m.Detalle_Propuesta_Hospedaje_Cant,
        m.Detalle_Propuesta_Hospedaje_Precio,
        m.Detalle_Propuesta_Hospedaje_Subtotal
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Ciudad c ON c.nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI
    JOIN SELECT_US.Hospedaje hosp ON hosp.nombre = m.Hospedaje_Nombre AND hosp.id_ciudad = c.id_ciudad
    JOIN SELECT_US.Habitacion h ON h.nombre_habitacion = m.Habitacion_Nombre AND h.id_hospedaje = hosp.id_hospedaje
    WHERE m.Detalle_Propuesta_Hospedaje_Cant IS NOT NULL;
END
GO

Create PROCEDURE SELECT_US.migrar_encuestas
AS
BEGIN
    INSERT INTO SELECT_US.Encuesta (id_encuesta, fecha_realizacion, comentarios, id_cliente, id_agente)
    SELECT DISTINCT
        m.Encuesta_Codigo_Encuesta,
        m.Encuesta_Fecha_Encuesta,
        CAST(m.Encuesta_Comentarios AS NVARCHAR(MAX)),
        c.id_cliente,
        a.legajo
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Cliente c ON c.dni = m.Cliente_Dni
    JOIN SELECT_US.Agente a ON a.legajo = m.Agente_Legajo
    WHERE m.Encuesta_Codigo_Encuesta IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_valoracion_aspecto
AS
BEGIN
    INSERT INTO SELECT_US.Valoracion_Aspecto (id_encuesta, id_aspecto, puntaje)
    SELECT DISTINCT
        m.Encuesta_Codigo_Encuesta,
        asp.id_aspecto,
        m.Detalle_Encuesta_Puntaje
    FROM gd_esquema.Maestra m
    JOIN SELECT_US.Aspecto asp ON asp.nombre = m.Aspecto_Aspecto
    WHERE m.Detalle_Encuesta_Puntaje IS NOT NULL;
END
GO

CREATE PROCEDURE SELECT_US.migrar_estados_propuesta
AS
BEGIN
    INSERT INTO SELECT_US.Estado_Propuesta (nombre)
    SELECT DISTINCT Propuesta_Estado FROM gd_esquema.Maestra WHERE Propuesta_Estado IS NOT NULL;
END
GO

-- =========================================================================================
-- PARTE 4: EJECUCIÓN DE LA MIGRACIÓN
-- =========================================================================================
-- 1. Maestras puras
EXEC SELECT_US.migrar_provincias;
EXEC SELECT_US.migrar_paises;
EXEC SELECT_US.migrar_ciudades;
EXEC SELECT_US.migrar_canales_venta;
EXEC SELECT_US.migrar_medios_pago;
EXEC SELECT_US.migrar_aspectos;
EXEC SELECT_US.migrar_alianzas;
EXEC SELECT_US.migrar_proveedores;

-- 2. Intermedias
EXEC SELECT_US.migrar_localidades;
EXEC SELECT_US.migrar_domicilios;
EXEC SELECT_US.migrar_aeropuertos;
EXEC SELECT_US.migrar_aerolineas;

-- 3. Entidades Principales
EXEC SELECT_US.migrar_agencias;
EXEC SELECT_US.migrar_clientes;
EXEC SELECT_US.migrar_agentes;

-- 4. Servicios
EXEC SELECT_US.migrar_vuelos;
EXEC SELECT_US.migrar_hospedajes;
EXEC SELECT_US.migrar_habitaciones;
EXEC SELECT_US.migrar_excursiones;


EXEC SELECT_US.migrar_estados_propuesta;

-- Transacciones
EXEC SELECT_US.migrar_solicitudes;
EXEC SELECT_US.migrar_detalle_solicitudes; -- Faltaba ejecutar este
EXEC SELECT_US.migrar_propuestas;
EXEC SELECT_US.migrar_ventas;
EXEC SELECT_US.migrar_venta_propuesta; -- El nuevo intermedio

-- Reservas de Ventas
EXEC SELECT_US.migrar_reservas_vuelos;
EXEC SELECT_US.migrar_reservas_habitaciones;
EXEC SELECT_US.migrar_reservas_excursiones;

-- Detalles de Propuestas y Encuestas
EXEC SELECT_US.migrar_propuesta_vuelo;
EXEC SELECT_US.migrar_propuesta_habitacion;
EXEC SELECT_US.migrar_encuestas;
EXEC SELECT_US.migrar_valoracion_aspecto;
GO

-- =========================================================================================
-- PARTE 5: ÍNDICES RECOMENDADOS (Para performance en las correcciones)
-- =========================================================================================
CREATE NONCLUSTERED INDEX IX_Venta_Cliente ON SELECT_US.Venta(id_cliente);
CREATE NONCLUSTERED INDEX IX_Solicitud_Cliente ON SELECT_US.Solicitud(id_cliente);
CREATE NONCLUSTERED INDEX IX_Vuelo_Aerolinea ON SELECT_US.Vuelo(id_aerolinea);
GO

--Completar los Stored Procedures faltantes: 
    --Reserva_Habitacion y Reserva_Excursion.
    --Propuesta_Vuelo y Propuesta_Habitacion.
    --Encuesta y Valoracion_Aspecto

/*
Nota sobre Hospedajes: [gd_esquema].[Maestra]
En la tabla Maestra el hospedaje tiene Ciudad y Pais, pero no tiene Provincia.
Como en tu DER la Localidad requiere sí o sí una Provincia (id_provincia NOT NULL),
van a tener que decidir en su Estrategia.pdf cómo manejan esto 
(por ejemplo, insertando una provincia genérica "Sin Especificar" 
o mapeando la ciudad del hospedaje directamente a la tabla Localidad sin provincia,
lo que implicaría cambiar el DER). 
Para este script, usé las localidades de Agencias, Agentes y Clientes que sí vienen con provincia.
*/


--revisar estado de propuesta si debe ser o no una entidad

-- Revisar logica de migrar_paises

-- linea 535 revisar si pueden haber dni duplicados


--Agregar detalle de solicitud


--Estado propuesta, Ciudad no existen, propuesta_venta

--Todo relacionado con Habitacion, hospedaje no funciona