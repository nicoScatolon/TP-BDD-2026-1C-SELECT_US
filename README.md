# Gestión de Viajes — Trabajo Práctico SQL / BI (BDD 1C 2026)

Trabajo práctico grupal de Gestión de Datos / Bases de Datos (UTN FRBA, curso K3052, Grupo 24), enfocado en el rediseño y migración de un modelo transaccional (OLTP) a partir de una tabla maestra y en la construcción de un modelo dimensional de Inteligencia de Negocios (BI) en SQL Server 2022.

## Integrantes
- Franco Ibañez (213.798-7)
- Mateo Brancato (215.121-2)
- Nicolás Scatolon (214.125-5)
- Franco German Carapezza (213.563-2 — responsable: `fcarapezza@frba.utn.edu.ar`)

## Estructura del repositorio
- `DER.jpeg`: Diagrama Entidad-Relación del modelo transaccional.
- `Enunciado.pdf`: Consigna oficial del TP (FRBA – Gestión de Viajes, 1.º Cuatrimestre 2026).
- `Estrategias.pdf`: Decisiones de diseño y correcciones de las entregas 1, 2 y 3.
- `script_creacion_inicial.sql`: Creación del esquema del grupo, modelo OLTP y migración desde la tabla maestra.
- `script_creacion_BI.sql`: Creación del modelo dimensional (`BI_*`), carga desde el modelo transaccional y vistas de indicadores.
- `script_drop_BI.sql`: Limpieza y actualización de objetos/vistas del modelo de BI.
- `script_drop_schemas.sql`: Eliminación de esquemas creados para pruebas.
- `.gitattributes` / `.gitignore`: Configuración de Git.

## Alcance técnico
- **Modelo OLTP:** ventas directas (vuelos, hospedajes/habitaciones, excursiones), propuestas a medida y encuestas; control de colisiones con `COLLATE`, claves compuestas, consolidación con `GROUP BY` y trazabilidad de precios.
- **Modelo BI:** tablas de hechos separadas (`Fact_Solicitud`, `Fact_Propuesta`, `Fact_Venta`, `Fact_Encuesta`), manejo explícito de nulos y vistas para métricas de negocio.

## Ejecución
1. Crear la base `GD1C2026` y cargar la tabla maestra de la cátedra.
2. Ejecutar `script_creacion_inicial.sql`.
3. Ejecutar `script_creacion_BI.sql` (y usar `script_drop_BI.sql` / `script_drop_schemas.sql` solo para resetear pruebas).
