\set ON_ERROR_STOP off
\set VERBOSITY verbose
-- Esperado: violación de unicidad, 23505.
INSERT INTO informe(analisis_id,titulo) VALUES(1,'Informe duplicado');
