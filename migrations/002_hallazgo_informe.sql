BEGIN;
CREATE TABLE hallazgo (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 analisis_id integer NOT NULL REFERENCES analisis(id),
 titulo text NOT NULL CHECK (btrim(titulo)<>''),
 severidad text NOT NULL CHECK (severidad IN ('alta','media','baja')),
 recomendacion text NOT NULL CHECK (btrim(recomendacion)<>''),
 UNIQUE (analisis_id,titulo)
);
CREATE TABLE informe (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 analisis_id integer NOT NULL UNIQUE REFERENCES analisis(id),
 titulo text NOT NULL CHECK (char_length(btrim(titulo)) BETWEEN 5 AND 80),
 creado_en timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE FUNCTION informe_exige_analisis_completado() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF EXISTS (SELECT 1 FROM analisis WHERE id=NEW.analisis_id AND estado<>'completado') THEN
   RAISE check_violation USING MESSAGE='El análisis debe estar completado';
 END IF;
 RETURN NEW;
END;
$$;
CREATE TRIGGER informe_analisis_completado BEFORE INSERT OR UPDATE OF analisis_id ON informe
FOR EACH ROW EXECUTE FUNCTION informe_exige_analisis_completado();
COMMIT;
