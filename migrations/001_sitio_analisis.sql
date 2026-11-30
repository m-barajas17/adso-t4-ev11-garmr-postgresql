BEGIN;
CREATE TABLE sitio (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nombre text NOT NULL UNIQUE CHECK (btrim(nombre)<>''),
 url text NOT NULL UNIQUE CHECK (url ~ '^https://[A-Za-z0-9.-]+[.]test$')
);
CREATE TABLE analisis (
 id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 sitio_id integer NOT NULL REFERENCES sitio(id),
 fecha date NOT NULL,
 estado text NOT NULL CHECK (estado IN ('completado','en_revision'))
);
COMMIT;
