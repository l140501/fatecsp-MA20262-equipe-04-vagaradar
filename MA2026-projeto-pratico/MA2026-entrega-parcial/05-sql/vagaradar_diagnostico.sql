-- vagaradar_diagnostico.sql — consultas de auditoria na staging (devem devolver 0 linhas)

-- D1) IDs de vaga duplicados em stg_vagas
SELECT TRIM(ID_Vaga) AS id_vaga, COUNT(*) AS vezes
FROM stg_vagas
GROUP BY TRIM(ID_Vaga)
HAVING COUNT(*) > 1;

-- D2) Cidades de stg_vagas ausentes em stg_cidades
SELECT DISTINCT TRIM(v.Cidade) AS cidade_orfa
FROM stg_vagas v
LEFT JOIN stg_cidades c ON TRIM(c.Cidade) = TRIM(v.Cidade)
WHERE c.Cidade IS NULL;

-- D3) Cargos de referência referenciados em stg_cargos_vinculados ausentes em stg_cargos_referencia
SELECT DISTINCT TRIM(cv.id_cargo) AS id_cargo_orfao
FROM stg_cargos_vinculados cv
LEFT JOIN stg_cargos_referencia cr ON TRIM(cr.id_cargo) = TRIM(cv.id_cargo)
WHERE NULLIF(TRIM(cv.id_cargo), '') IS NOT NULL
  AND cr.id_cargo IS NULL;

-- D4) Vagas aceitas sem id_cargo mapeado (pendência herdada da Etapa 2: id_vaga 4464697734)
SELECT TRIM(cv.id_vaga) AS id_vaga, TRIM(cv.Cargos) AS cargo_raw
FROM stg_cargos_vinculados cv
WHERE TRIM(cv.id_vaga) IN (SELECT TRIM(ID_Vaga) FROM stg_vagas)
  AND NULLIF(TRIM(cv.id_cargo), '') IS NULL;