BEGIN;
INSERT INTO sitio(nombre,url) VALUES ('Portal de práctica','https://portal.garmr.test'),('Catálogo de práctica','https://catalogo.garmr.test');
INSERT INTO analisis(sitio_id,fecha,estado) VALUES (1,'2026-11-25','completado'),(2,'2026-11-26','en_revision');
INSERT INTO hallazgo(analisis_id,titulo,severidad,recomendacion) VALUES
 (1,'Política de contenido por revisar','media','Revisar las directivas con el equipo responsable.'),
 (1,'Configuración de cookies por verificar','baja','Revisar los atributos definidos en el estándar interno.');
COMMIT;
