DO $$ BEGIN
 IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname='garmr_lector') THEN CREATE ROLE garmr_lector NOLOGIN; END IF;
 IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname='garmr_operador') THEN CREATE ROLE garmr_operador NOLOGIN; END IF;
END $$;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO garmr_lector,garmr_operador;
GRANT SELECT ON vw_analisis_resumen TO garmr_lector;
GRANT SELECT ON sitio,analisis,hallazgo,informe TO garmr_operador;
GRANT INSERT (analisis_id,titulo) ON informe TO garmr_operador;
GRANT USAGE ON SEQUENCE informe_id_seq TO garmr_operador;
