-- K1) Batimento Etapa 2 (Staging) x Banco SQLite (espelha tabela superior da aba Conferencia)
SELECT 'Salário Médio (R$)' AS indicador,
       (SELECT ROUND(AVG(CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_medio), 'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2))), 2) FROM stg_vagas) AS etapa_2_staging,
       (SELECT ROUND(AVG(salario_medio), 5) FROM fato_vagas) AS banco_sqlite,
       ROUND((SELECT AVG(salario_medio) FROM fato_vagas) -
             (SELECT ROUND(AVG(CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_medio), 'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2))), 2) FROM stg_vagas), 5) AS diferenca
UNION ALL
SELECT 'Aceitas em fVagas',
       (SELECT COUNT(*) FROM stg_vagas),
       (SELECT COUNT(*) FROM vagas),
       (SELECT COUNT(*) FROM vagas) - (SELECT COUNT(*) FROM stg_vagas)
UNION ALL
SELECT 'Cargos vinculados (vagas aceitas)',
       (SELECT COUNT(*) FROM stg_cargos_vinculados WHERE TRIM(id_vaga) IN (SELECT TRIM(ID_Vaga) FROM stg_vagas)),
       (SELECT COUNT(*) FROM cargos_vinculados),
       (SELECT COUNT(*) FROM cargos_vinculados) - (SELECT COUNT(*) FROM stg_cargos_vinculados WHERE TRIM(id_vaga) IN (SELECT TRIM(ID_Vaga) FROM stg_vagas))
UNION ALL
SELECT 'Cargos de referência',
       (SELECT COUNT(*) FROM stg_cargos_referencia),
       (SELECT COUNT(*) FROM cargos_referencia),
       (SELECT COUNT(*) FROM cargos_referencia) - (SELECT COUNT(*) FROM stg_cargos_referencia)
UNION ALL
SELECT 'Cidades / Regiões',
       (SELECT COUNT(*) FROM stg_cidades),
       (SELECT COUNT(*) FROM cidades),
       (SELECT COUNT(*) FROM cidades) - (SELECT COUNT(*) FROM stg_cidades)
UNION ALL
SELECT 'Dias no calendário (2026)',
       365,
       (SELECT COUNT(*) FROM calendario),
       (SELECT COUNT(*) FROM calendario) - 365;

-- K2) Integridade referencial nativa do SQLite (deve retornar 0 linhas)
PRAGMA foreign_key_check;

-- K3) Testes de integridade do modelo (espelha tabela inferior da aba Conferencia)
SELECT 'Vagas sem Cargo (sem vínculo)' AS teste, COUNT(*) AS ocorrencias
FROM vagas v
LEFT JOIN cargos_vinculados cv ON cv.id_vaga = v.id_vaga
WHERE cv.id_vaga IS NULL
UNION ALL
SELECT 'Vagas sem Cidade', COUNT(*)
FROM vagas v
LEFT JOIN cidades c ON c.cidade = v.cidade
WHERE c.cidade IS NULL
UNION ALL
SELECT 'Vagas sem Data', COUNT(*)
FROM vagas v
LEFT JOIN calendario cal ON cal.data = v.data_publicacao
WHERE cal.data IS NULL
UNION ALL
SELECT 'PK Duplicada Cargo (CargosVinculados)', COUNT(*)
FROM (
    SELECT TRIM(id_vaga)
    FROM stg_cargos_vinculados
    GROUP BY TRIM(id_vaga)
    HAVING COUNT(*) > 1
);

-- K4) KPIs globais das medidas DAX (Etapa 3)
SELECT
    COUNT(*) AS vagas_postadas,
    ROUND(AVG(salario_medio), 2) AS salario_medio_ti,
    ROUND(AVG(salario_brasil_estimado), 2) AS salario_medio_brasil,
    SUM(flag_remoto) AS qtd_vagas_remotas
FROM fato_vagas;