BEGIN;
-- Solo se genera a partir de un análisis completado.
INSERT INTO informe(analisis_id,titulo)
SELECT id,'Informe del portal de práctica' FROM analisis WHERE id=1 AND estado='completado';
COMMIT;
SELECT id,analisis_id,titulo FROM informe WHERE analisis_id=1;
