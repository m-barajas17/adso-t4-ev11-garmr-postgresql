\set ON_ERROR_STOP off
\set VERBOSITY verbose
-- FK sitio / 23503
INSERT INTO analisis(sitio_id,fecha,estado) VALUES (999,'2026-11-25','completado');
-- FK análisis / 23503
INSERT INTO hallazgo(analisis_id,titulo,severidad,recomendacion) VALUES(999,'Prueba','baja','Revisar');
-- Dominio severidad / 23514
UPDATE hallazgo SET severidad='crítica' WHERE id=1;
-- Dominio estado / 23514
UPDATE analisis SET estado='desconocido' WHERE id=1;
-- Análisis en revisión / 23514
INSERT INTO informe(analisis_id,titulo) VALUES(2,'Informe prematuro');
