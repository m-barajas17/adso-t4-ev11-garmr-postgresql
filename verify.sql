SELECT 'sitio' AS tabla,count(*) FROM sitio UNION ALL SELECT 'analisis',count(*) FROM analisis
UNION ALL SELECT 'hallazgo',count(*) FROM hallazgo UNION ALL SELECT 'informe',count(*) FROM informe ORDER BY 1;
SELECT table_name,ordinal_position,column_name,data_type,is_nullable
  FROM information_schema.columns WHERE table_schema='public' ORDER BY 1,2;
SELECT conrelid::regclass AS tabla,conname,pg_get_constraintdef(oid) AS regla
  FROM pg_constraint WHERE conrelid IN ('sitio'::regclass,'analisis'::regclass,'hallazgo'::regclass,'informe'::regclass) ORDER BY 2;
SELECT indexname,indexdef FROM pg_indexes WHERE schemaname='public' ORDER BY 1;
SELECT tgname,pg_get_triggerdef(oid) FROM pg_trigger WHERE tgrelid='informe'::regclass AND NOT tgisinternal;
