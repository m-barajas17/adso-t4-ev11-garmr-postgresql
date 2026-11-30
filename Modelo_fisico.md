# GARMR | Modelo físico propuesto v1.0.0

- `sitio` (1) → (0..n) `analisis`. Cada análisis tiene un sitio existente.
- `analisis` (1) → (0..n) `hallazgo`. Cada hallazgo tiene un análisis existente.
- `analisis` (1) → (0..1) `informe`. Se exige estado completado y FK única.

| Objeto | Tipos, reglas y trazabilidad |
|---|---|
| sitio | id integer identity PK, nombre text obligatorio único, url text obligatoria única .test. RF-01, RF-02. |
| analisis | id integer identity PK, sitio_id integer NOT NULL FK, fecha date NOT NULL, estado text NOT NULL con catálogo. RF-01, RF-02, RF-03. |
| hallazgo | id integer identity PK, analisis_id integer NOT NULL FK, titulo text con contenido, severidad text alta/media/baja, recomendacion text con contenido. Un título por análisis. RF-02, RF-03. |
| informe | id integer identity PK, analisis_id integer NOT NULL UNIQUE FK, titulo text de 5 a 80 caracteres, creado_en timestamptz con valor por defecto. Trigger valida el estado de origen. RF-03. |
| vw_analisis_resumen | Datos del sitio y análisis con conteo de hallazgos. RF-01. |
| hallazgo_analisis_severidad_idx | Índice compuesto verificado con EXPLAIN. RF-02. |
