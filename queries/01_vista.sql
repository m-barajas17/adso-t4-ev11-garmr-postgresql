CREATE VIEW vw_analisis_resumen AS
SELECT a.id,s.nombre,s.url,a.fecha,a.estado,count(h.id) AS hallazgos
FROM analisis a JOIN sitio s ON s.id=a.sitio_id LEFT JOIN hallazgo h ON h.analisis_id=a.id
GROUP BY a.id,s.id;
