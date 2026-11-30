\set ON_ERROR_STOP off
\set VERBOSITY verbose
-- Esperado: permitido
BEGIN;
SET LOCAL ROLE garmr_lector;
SELECT * FROM vw_analisis_resumen;
ROLLBACK;
-- Esperado: denegado 42501
BEGIN;
SET LOCAL ROLE garmr_lector;
SELECT * FROM hallazgo;
ROLLBACK;
-- Esperado: permitido
BEGIN;
SET LOCAL ROLE garmr_operador;
SELECT * FROM hallazgo;
ROLLBACK;
-- Esperado: denegado 42501
BEGIN;
SET LOCAL ROLE garmr_operador;
DELETE FROM informe WHERE id=1;
ROLLBACK;
