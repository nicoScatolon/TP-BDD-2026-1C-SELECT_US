USE [GD1C2026]
GO



-- ------------------------------------------------------------------------------------------
-- --------CREACION_DE_TABLAS----------------------------------------------------------------
-- ------------------------------------------------------------------------------------------

CREATE TABLE SELECT_US.BI_Tiempo_Dim (
    id_tiempo       BIGINT IDENTITY(1,1) PRIMARY KEY,
    fecha           DATE          NOT NULL,
    anio            INT           NOT NULL,
    cuatrimestre    INT           NOT NULL,
    mes             INT           NOT NULL,
    temporada       NVARCHAR(255)  NOT NULL
);
GO

CREATE TABLE SELECT_US.BI_Cliente_Dim (
    id_cliente_dim      BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_cliente_orig     BIGINT          NOT NULL,   -- FK logica al transaccional
    nombre              NVARCHAR(255),
    apellido            NVARCHAR(255),
    fecha_nacimiento    DATE,
    rango_etario        NVARCHAR(50)
);
GO

CREATE TABLE SELECT_US.BI_Agente_Dim (
    id_agente_dim       BIGINT IDENTITY(1,1) PRIMARY KEY,
    legajo              BIGINT          NOT NULL,   -- FK logica al transaccional
    nombre              NVARCHAR(255),
    apellido            NVARCHAR(255),
    fecha_nacimiento    DATE,
    rango_etario        NVARCHAR(50)
);
GO

CREATE TABLE SELECT_US.BI_Canal_Venta_Dim (
    id_canal_dim        BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_canal_orig       BIGINT          NOT NULL,   -- FK logica al transaccional
    descripcion         NVARCHAR(255)
);
GO

CREATE TABLE SELECT_US.BI_Tipo_Servicio_Dim (
    id_tipo_servicio_dim    BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion             NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE SELECT_US.BI_Estado_Dim (
    id_estado_dim       BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_estado_orig      BIGINT          NOT NULL,   -- FK logica al transaccional
    descripcion         NVARCHAR(255)
);
GO

CREATE TABLE SELECT_US.BI_Aspecto_Dim (
    id_aspecto_dim      BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_aspecto_orig     BIGINT          NOT NULL,   -- FK logica al transaccional
    descripcion         NVARCHAR(255)
);
GO


CREATE TABLE SELECT_US.BI_Fact_Venta (
    id_fact_venta           BIGINT IDENTITY(1,1) PRIMARY KEY,
    nro_venta               BIGINT          NOT NULL,   
    id_tiempo               BIGINT          NOT NULL,
    id_cliente_dim          BIGINT          NOT NULL,
    id_agente_dim           BIGINT          NULL,       
    id_canal_dim            BIGINT          NOT NULL,
    id_tipo_servicio_dim    BIGINT          NOT NULL,
    importe_total_venta     DECIMAL(18,2),
    CONSTRAINT FK_BI_FV_Tiempo   FOREIGN KEY (id_tiempo)            REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FV_Cliente  FOREIGN KEY (id_cliente_dim)       REFERENCES SELECT_US.BI_Cliente_Dim(id_cliente_dim),
    CONSTRAINT FK_BI_FV_Agente   FOREIGN KEY (id_agente_dim)        REFERENCES SELECT_US.BI_Agente_Dim(id_agente_dim),
    CONSTRAINT FK_BI_FV_Canal    FOREIGN KEY (id_canal_dim)         REFERENCES SELECT_US.BI_Canal_Venta_Dim(id_canal_dim),
    CONSTRAINT FK_BI_FV_TipoServ FOREIGN KEY (id_tipo_servicio_dim) REFERENCES SELECT_US.BI_Tipo_Servicio_Dim(id_tipo_servicio_dim)
);
GO

CREATE TABLE SELECT_US.BI_Fact_Solicitud (
    id_fact_solicitud       BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud            BIGINT          NOT NULL,   
    id_tiempo_solicitud     BIGINT          NOT NULL,   
    id_tiempo_inicio_viaje  BIGINT          NULL,       
    id_cliente_dim          BIGINT          NOT NULL,
    id_agente_dim           BIGINT          NOT NULL,
    presupuesto_estimado    DECIMAL(18,2),
    dias_anticipacion       INT,                        
    CONSTRAINT FK_BI_FS_TiempoSol FOREIGN KEY (id_tiempo_solicitud)    REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FS_TiempoIni FOREIGN KEY (id_tiempo_inicio_viaje) REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FS_Cliente   FOREIGN KEY (id_cliente_dim)         REFERENCES SELECT_US.BI_Cliente_Dim(id_cliente_dim),
    CONSTRAINT FK_BI_FS_Agente    FOREIGN KEY (id_agente_dim)          REFERENCES SELECT_US.BI_Agente_Dim(id_agente_dim)
);
GO

CREATE TABLE SELECT_US.BI_Fact_Propuesta (
    id_fact_propuesta       BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_propuesta            BIGINT          NOT NULL,   
    id_solicitud            BIGINT          NOT NULL,  
    id_tiempo_solicitud     BIGINT          NOT NULL,   
    id_tiempo_propuesta     BIGINT          NOT NULL,   
    id_tiempo_inicio_viaje  BIGINT          NULL,       
    id_cliente_dim          BIGINT          NOT NULL,
    id_agente_dim           BIGINT          NOT NULL,
    id_estado_dim           BIGINT          NOT NULL,
    importe_total_propuesta DECIMAL(18,2),
    desvio_presupuesto      DECIMAL(18,2),              
    dias_respuesta_agente   INT,                       
    CONSTRAINT FK_BI_FP_TiempoSol  FOREIGN KEY (id_tiempo_solicitud)    REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FP_TiempoProp FOREIGN KEY (id_tiempo_propuesta)    REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FP_TiempoIni  FOREIGN KEY (id_tiempo_inicio_viaje) REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FP_Cliente    FOREIGN KEY (id_cliente_dim)         REFERENCES SELECT_US.BI_Cliente_Dim(id_cliente_dim),
    CONSTRAINT FK_BI_FP_Agente     FOREIGN KEY (id_agente_dim)          REFERENCES SELECT_US.BI_Agente_Dim(id_agente_dim),
    CONSTRAINT FK_BI_FP_Estado     FOREIGN KEY (id_estado_dim)          REFERENCES SELECT_US.BI_Estado_Dim(id_estado_dim)
);
GO

CREATE TABLE SELECT_US.BI_Fact_Encuesta (
    id_fact_encuesta    BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_encuesta         BIGINT          NOT NULL,   
    id_tiempo           BIGINT          NOT NULL,
    id_cliente_dim      BIGINT          NOT NULL,
    id_agente_dim       BIGINT          NOT NULL,
    id_aspecto_dim      BIGINT          NOT NULL,
    puntaje             INT,
    CONSTRAINT FK_BI_FE_Tiempo   FOREIGN KEY (id_tiempo)       REFERENCES SELECT_US.BI_Tiempo_Dim(id_tiempo),
    CONSTRAINT FK_BI_FE_Cliente  FOREIGN KEY (id_cliente_dim)  REFERENCES SELECT_US.BI_Cliente_Dim(id_cliente_dim),
    CONSTRAINT FK_BI_FE_Agente   FOREIGN KEY (id_agente_dim)   REFERENCES SELECT_US.BI_Agente_Dim(id_agente_dim),
    CONSTRAINT FK_BI_FE_Aspecto  FOREIGN KEY (id_aspecto_dim)  REFERENCES SELECT_US.BI_Aspecto_Dim(id_aspecto_dim)
);
GO

-- ------------------------------------------------------------------------------------------
-- --------PROCEDIMIENTOS----------------------------------------------------------------
-- ------------------------------------------------------------------------------------------


CREATE PROCEDURE SELECT_US.BI_poblar_tiempo_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Tiempo_Dim (fecha, anio, cuatrimestre, mes, temporada)
    SELECT DISTINCT
        fecha,
        YEAR(fecha) AS anio,
        CEILING(CAST(MONTH(fecha) AS FLOAT) / 4) AS cuatrimestre,
        MONTH(fecha) AS mes,
        CASE
            WHEN MONTH(fecha) BETWEEN 1  AND 3  THEN 'Verano'
            WHEN MONTH(fecha) BETWEEN 4  AND 6  THEN 'Otono'
            WHEN MONTH(fecha) BETWEEN 7  AND 9  THEN 'Invierno'
            WHEN MONTH(fecha) BETWEEN 10 AND 12 THEN 'Primavera'
        END AS temporada
    FROM (
        SELECT fecha       FROM SELECT_US.Venta      WHERE fecha            IS NOT NULL
        UNION
        SELECT fecha_sol   FROM SELECT_US.Solicitud  WHERE fecha_sol        IS NOT NULL
        UNION
        SELECT fecha_inicio_t FROM SELECT_US.Solicitud WHERE fecha_inicio_t IS NOT NULL
        UNION
        SELECT fecha_emision  FROM SELECT_US.Propuesta WHERE fecha_emision  IS NOT NULL
        UNION
        SELECT fecha_desde    FROM SELECT_US.Propuesta WHERE fecha_desde    IS NOT NULL
        UNION
        SELECT fecha_realizacion FROM SELECT_US.Encuesta WHERE fecha_realizacion IS NOT NULL
    ) AS todas_las_fechas(fecha);
END
GO


CREATE PROCEDURE SELECT_US.BI_poblar_cliente_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Cliente_Dim (id_cliente_orig, nombre, apellido, fecha_nacimiento, rango_etario)
    SELECT
        c.id_cliente,
        c.nombre,
        c.apellido,
        c.fecha_nac,
        CASE
            WHEN c.fecha_nac IS NULL
                THEN 'Sin Datos'
            WHEN DATEDIFF(YEAR, c.fecha_nac, GETDATE()) <= 25
                THEN 'Menores de 25 años inclusive'
            WHEN DATEDIFF(YEAR, c.fecha_nac, GETDATE()) <= 35
                THEN 'Entre 25 y 35 años inclusive'
            WHEN DATEDIFF(YEAR, c.fecha_nac, GETDATE()) <= 50
                THEN 'Entre 35 y 50 años inclusive'
            ELSE 'Mayores de 50 anios'
        END AS rango_etario
    FROM SELECT_US.Cliente c;
END
GO


CREATE PROCEDURE SELECT_US.BI_poblar_agente_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Agente_Dim (legajo, nombre, apellido, fecha_nacimiento, rango_etario)
    SELECT
        a.legajo,
        a.nombre,
        a.apellido,
        a.fecha_nac,
        CASE
            WHEN a.fecha_nac IS NULL
                THEN 'Sin Datos'
            WHEN DATEDIFF(YEAR, a.fecha_nac, GETDATE()) <= 35
                THEN 'Entre 25 y 35 años'
            WHEN DATEDIFF(YEAR, a.fecha_nac, GETDATE()) <= 50
                THEN 'Entre 35 y 50 años'
            ELSE 'Mayores de 50 años'
        END AS rango_etario
    FROM SELECT_US.Agente a;
END
GO

CREATE PROCEDURE SELECT_US.BI_poblar_canal_venta_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Canal_Venta_Dim (id_canal_orig, descripcion)
    SELECT id_canal_venta, nombre
    FROM SELECT_US.Canal_Venta;
END
GO

CREATE PROCEDURE SELECT_US.BI_poblar_tipo_servicio_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Tipo_Servicio_Dim (descripcion)
    VALUES ('Venta Directa'), ('Propuesta a Medida');
END
GO


CREATE PROCEDURE SELECT_US.BI_poblar_estado_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Estado_Dim (id_estado_orig, descripcion)
    SELECT id_estado, nombre
    FROM SELECT_US.Estado_Propuesta;
END
GO

CREATE PROCEDURE SELECT_US.BI_poblar_aspecto_dim
AS
BEGIN
    INSERT INTO SELECT_US.BI_Aspecto_Dim (id_aspecto_orig, descripcion)
    SELECT id_aspecto, nombre
    FROM SELECT_US.Aspecto;
END
GO

CREATE PROCEDURE SELECT_US.BI_poblar_fact_venta
AS
BEGIN
    INSERT INTO SELECT_US.BI_Fact_Venta (
        nro_venta, 
        id_tiempo, 
        id_cliente_dim, 
        id_agente_dim,
        id_canal_dim, 
        id_tipo_servicio_dim, 
        importe_total_venta
    )
    SELECT
        v.id_venta,
        t.id_tiempo,
        cd.id_cliente_dim,
        ad.id_agente_dim,
        cv.id_canal_dim,
        ts.id_tipo_servicio_dim,
        v.importe_total
    FROM SELECT_US.Venta v
    JOIN SELECT_US.BI_Tiempo_Dim t       ON t.fecha         = v.fecha
    JOIN SELECT_US.BI_Cliente_Dim cd     ON cd.id_cliente_orig = v.id_cliente
    JOIN SELECT_US.BI_Canal_Venta_Dim cv ON cv.id_canal_orig   = v.id_canal_venta
    JOIN SELECT_US.BI_Agente_Dim ad      ON ad.legajo          = v.legajo_agente
    JOIN SELECT_US.BI_Tipo_Servicio_Dim ts ON ts.descripcion =
        CASE
            WHEN EXISTS (SELECT 1 FROM SELECT_US.Venta_Propuesta pxv WHERE pxv.id_venta = v.id_venta)
            THEN 'Propuesta a Medida'
            ELSE 'Venta Directa'
        END;
END
GO
 
CREATE PROCEDURE SELECT_US.BI_poblar_fact_solicitud
AS
BEGIN
    INSERT INTO SELECT_US.BI_Fact_Solicitud (
        id_solicitud, id_tiempo_solicitud, id_tiempo_inicio_viaje,
        id_cliente_dim, id_agente_dim, presupuesto_estimado, dias_anticipacion
    )
    SELECT
        s.id_solicitud,
        tsol.id_tiempo,
        tini.id_tiempo,     
        cd.id_cliente_dim,
        ad.id_agente_dim,
        s.presupuesto_estimado,
        CASE
            WHEN s.fecha_inicio_t IS NOT NULL AND s.fecha_sol IS NOT NULL
            THEN DATEDIFF(DAY, s.fecha_sol, s.fecha_inicio_t)
            ELSE NULL
        END --dias_anticipacion
    FROM SELECT_US.Solicitud s
    JOIN SELECT_US.BI_Tiempo_Dim tsol ON tsol.fecha = s.fecha_sol
    LEFT JOIN SELECT_US.BI_Tiempo_Dim tini ON tini.fecha = s.fecha_inicio_t
    JOIN SELECT_US.BI_Cliente_Dim cd ON cd.id_cliente_orig = s.id_cliente
    JOIN SELECT_US.BI_Agente_Dim ad  ON ad.legajo          = s.id_agente;
END
GO
 
CREATE PROCEDURE SELECT_US.BI_poblar_fact_propuesta
AS
BEGIN
    INSERT INTO SELECT_US.BI_Fact_Propuesta (
        id_propuesta, id_solicitud,
        id_tiempo_solicitud, id_tiempo_propuesta, id_tiempo_inicio_viaje,
        id_cliente_dim, id_agente_dim, id_estado_dim,
        importe_total_propuesta, desvio_presupuesto, dias_respuesta_agente
    )
    SELECT
        p.id_propuesta,
        p.id_solicitud,
        tsol.id_tiempo,
        tprop.id_tiempo,
        tini.id_tiempo,   
        cd.id_cliente_dim,
        ad.id_agente_dim,
        ed.id_estado_dim,
        p.importe_total,
        p.importe_total - s.presupuesto_estimado,--desvio
        CASE
            WHEN s.fecha_sol IS NOT NULL AND p.fecha_emision IS NOT NULL
            THEN DATEDIFF(DAY, s.fecha_sol, p.fecha_emision)
            ELSE NULL
        END-- Dias de respuesta
    FROM SELECT_US.Propuesta p
    JOIN SELECT_US.Solicitud s          ON s.id_solicitud    = p.id_solicitud
    JOIN SELECT_US.BI_Tiempo_Dim tsol   ON tsol.fecha        = s.fecha_sol
    JOIN SELECT_US.BI_Tiempo_Dim tprop  ON tprop.fecha       = p.fecha_emision
    LEFT JOIN SELECT_US.BI_Tiempo_Dim tini ON tini.fecha     = p.fecha_desde
    JOIN SELECT_US.BI_Cliente_Dim cd    ON cd.id_cliente_orig = s.id_cliente
    JOIN SELECT_US.BI_Agente_Dim ad     ON ad.legajo          = p.id_agente
    JOIN SELECT_US.BI_Estado_Dim ed     ON ed.id_estado_orig  = p.id_estado;
END
GO
 
CREATE PROCEDURE SELECT_US.BI_poblar_fact_encuesta
AS
BEGIN
    INSERT INTO SELECT_US.BI_Fact_Encuesta (
        id_encuesta, id_tiempo, id_cliente_dim, id_agente_dim, id_aspecto_dim, puntaje
    )
    SELECT
        e.id_encuesta,
        t.id_tiempo,
        cd.id_cliente_dim,
        ad.id_agente_dim,
        asd.id_aspecto_dim,
        va.puntaje
    FROM SELECT_US.Encuesta e
    JOIN SELECT_US.Valoracion_Aspecto va    ON va.id_encuesta    = e.id_encuesta
    JOIN SELECT_US.BI_Tiempo_Dim t          ON t.fecha           = e.fecha_realizacion
    JOIN SELECT_US.BI_Cliente_Dim cd        ON cd.id_cliente_orig = e.id_cliente
    JOIN SELECT_US.BI_Agente_Dim ad         ON ad.legajo          = e.id_agente
    JOIN SELECT_US.BI_Aspecto_Dim asd       ON asd.id_aspecto_orig = va.id_aspecto;
END
GO
 
 -- ------------------------------------------------------------------------------------------
-- --------EJECUCCION DE PROCEDIMIENTOS----------------------------------------------------------------
-- ------------------------------------------------------------------------------------------
EXEC SELECT_US.BI_poblar_tiempo_dim;
EXEC SELECT_US.BI_poblar_cliente_dim;
EXEC SELECT_US.BI_poblar_agente_dim;
EXEC SELECT_US.BI_poblar_canal_venta_dim;
EXEC SELECT_US.BI_poblar_tipo_servicio_dim;
EXEC SELECT_US.BI_poblar_estado_dim;
EXEC SELECT_US.BI_poblar_aspecto_dim;
EXEC SELECT_US.BI_poblar_fact_venta;
EXEC SELECT_US.BI_poblar_fact_solicitud;
EXEC SELECT_US.BI_poblar_fact_propuesta;
EXEC SELECT_US.BI_poblar_fact_encuesta;
GO
 
 -- ------------------------------------------------------------------------------------------
-- --------CREACION DE INDICES----------------------------------------------------------------
-- ------------------------------------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_BI_FV_Tiempo       ON SELECT_US.BI_Fact_Venta(id_tiempo);
CREATE NONCLUSTERED INDEX IX_BI_FV_Cliente      ON SELECT_US.BI_Fact_Venta(id_cliente_dim);
CREATE NONCLUSTERED INDEX IX_BI_FV_Canal        ON SELECT_US.BI_Fact_Venta(id_canal_dim);
CREATE NONCLUSTERED INDEX IX_BI_FV_TipoServ     ON SELECT_US.BI_Fact_Venta(id_tipo_servicio_dim);
CREATE NONCLUSTERED INDEX IX_BI_FS_TiempoSol    ON SELECT_US.BI_Fact_Solicitud(id_tiempo_solicitud);
CREATE NONCLUSTERED INDEX IX_BI_FS_Cliente      ON SELECT_US.BI_Fact_Solicitud(id_cliente_dim);
CREATE NONCLUSTERED INDEX IX_BI_FP_TiempoProp   ON SELECT_US.BI_Fact_Propuesta(id_tiempo_propuesta);
CREATE NONCLUSTERED INDEX IX_BI_FP_TiempoSol    ON SELECT_US.BI_Fact_Propuesta(id_tiempo_solicitud);
CREATE NONCLUSTERED INDEX IX_BI_FP_TiempoIni    ON SELECT_US.BI_Fact_Propuesta(id_tiempo_inicio_viaje);
CREATE NONCLUSTERED INDEX IX_BI_FP_Agente       ON SELECT_US.BI_Fact_Propuesta(id_agente_dim);
CREATE NONCLUSTERED INDEX IX_BI_FP_Estado       ON SELECT_US.BI_Fact_Propuesta(id_estado_dim);
CREATE NONCLUSTERED INDEX IX_BI_FE_Tiempo       ON SELECT_US.BI_Fact_Encuesta(id_tiempo);
CREATE NONCLUSTERED INDEX IX_BI_FE_Agente       ON SELECT_US.BI_Fact_Encuesta(id_agente_dim);
CREATE NONCLUSTERED INDEX IX_BI_FE_Aspecto      ON SELECT_US.BI_Fact_Encuesta(id_aspecto_dim);
GO