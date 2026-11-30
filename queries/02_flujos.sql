-- Listar análisis con conteo de hallazgos.
SELECT * FROM vw_analisis_resumen ORDER BY fecha DESC,id DESC;
-- Consultar hallazgos de un análisis.
SELECT id,titulo,severidad,recomendacion FROM hallazgo WHERE analisis_id=1 ORDER BY severidad,titulo;
-- Leer informe y su origen.
SELECT i.id,i.titulo,i.creado_en,s.nombre AS sitio FROM informe i
JOIN analisis a ON a.id=i.analisis_id JOIN sitio s ON s.id=a.sitio_id ORDER BY i.id;
