-- Ejecutar únicamente en una base desechable.
INSERT INTO hallazgo(analisis_id,titulo,severidad,recomendacion) SELECT CASE WHEN g%5=0 THEN 2 ELSE 1 END,'Dato '||g,CASE WHEN g%503=0 THEN 'baja' ELSE 'alta' END,'Revisar' FROM generate_series(1,12000) AS g;
ANALYZE;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,titulo FROM hallazgo WHERE analisis_id=1 AND severidad='baja';
CREATE INDEX hallazgo_analisis_severidad_idx ON hallazgo(analisis_id,severidad);
ANALYZE;
EXPLAIN (ANALYZE, BUFFERS) SELECT id,titulo FROM hallazgo WHERE analisis_id=1 AND severidad='baja';
