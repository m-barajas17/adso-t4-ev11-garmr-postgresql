# Laboratorio PostgreSQL · Evidencia 11

Miguel Barajas · Ficha 3404915 · Instructor Mauro Tarazona · SENA ADSO

PostgreSQL 17.12 fue la versión comprobada. Ten disponibles `psql`, `createdb`, `pg_dump` y `pg_restore`. Conéctate a un servidor de laboratorio con permisos para crear una base nueva y, cuando corresponda, roles. Usa tu configuración de conexión de PostgreSQL sin guardar credenciales en el proyecto. Ejecuta desde `Fuentes_o_Codigo` en una base vacía con el nombre indicado o reemplázalo por otro nombre nuevo:

```bash
createdb garmr_ev11
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f migrations/001_sitio_analisis.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f migrations/002_hallazgo_informe.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f seed/001_demo.sql
```

```bash
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f queries/01_vista.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f queries/02_flujos.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f roles/01_roles.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f transactions/01_generar_informe.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f queries/03_indices.sql
psql -X -d garmr_ev11 -f tests/01_integridad.sql
psql -X -d garmr_ev11 -f tests/02_permisos.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11 -f verify.sql
```

Las pruebas negativas y de roles generan errores SQL esperados. Comprueba los códigos frente a los TXT incluidos. En GARMR, el archivo adicional `tests/04_informe_duplicado.sql` prueba el duplicado tras ejecutar la transacción. Para comparar EXPLAIN, prepara otra base desechable con migraciones y semilla, sin los índices opcionales, y ejecuta el archivo `tests/03_carga_planes.sql`.

Para repetir el respaldo y la recuperación:

```bash
pg_dump -Fc -f respaldo_nuevo.dump garmr_ev11
createdb garmr_ev11_recuperada
pg_restore --exit-on-error -d garmr_ev11_recuperada respaldo_nuevo.dump
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11_recuperada -f verify.sql
psql -X -v ON_ERROR_STOP=1 -d garmr_ev11_recuperada -f queries/02_flujos.sql
```

También puedes usar el respaldo adjunto `../Pruebas_y_Resultados/respaldo.dump`. Los roles se crean en el servidor, no dentro del archivo de respaldo. Ejecuta `roles/01_roles.sql` previamente sobre una base con el esquema ya aplicado en ese servidor para crear los roles globales antes de restaurar el archivo en otra base vacía.

Compara esquema, restricciones, índices, conteos y consultas con origen. Espera 2 sitios, 2 análisis, 2 hallazgos y 1 informe. Revisa `Pruebas_y_Resultados/restauracion.txt` para el registro de la ejecución verificada.
