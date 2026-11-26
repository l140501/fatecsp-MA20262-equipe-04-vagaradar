-- vagaradar_carga.sql — carga dos dados tratados (Etapa 5)
-- Pré-requisito: vagaradar_ddl.sql executado e os 4 CSVs importados nas tabelas stg_*

PRAGMA foreign_keys = ON;

-- 0) Limpeza para reexecução (ordem inversa das FKs)
DELETE FROM cargos_vinculados;
DELETE FROM vagas;
DELETE FROM cargos_referencia;
DELETE FROM cidades;
DELETE FROM calendario;

-- 1) calendario: 01/01/2026 a 31/12/2026 (365 dias, idêntico ao dCalendario da Etapa 3)
INSERT INTO calendario (
    data, ano, mes, nome_mes, mes_abrev, ano_mes, mes_inicio,
    trimestre, dia_semana, nome_dia, fim_de_semana, feriado
)
WITH RECURSIVE dias(d) AS (
    SELECT DATE('2026-01-01')
    UNION ALL
    SELECT DATE(d, '+1 day') FROM dias WHERE d < '2026-12-31'
),
base AS (
    SELECT
        d,
        CAST(SUBSTR(d, 1, 4) AS INT) AS ano,
        CAST(SUBSTR(d, 6, 2) AS INT) AS mes,
        CASE CAST(SUBSTR(d, 6, 2) AS INT)
            WHEN 1 THEN 'Janeiro'   WHEN 2 THEN 'Fevereiro' WHEN 3 THEN 'Março'
            WHEN 4 THEN 'Abril'     WHEN 5 THEN 'Maio'      WHEN 6 THEN 'Junho'
            WHEN 7 THEN 'Julho'     WHEN 8 THEN 'Agosto'    WHEN 9 THEN 'Setembro'
            WHEN 10 THEN 'Outubro'  WHEN 11 THEN 'Novembro' ELSE 'Dezembro'
        END AS nome_mes,
        SUBSTR(d, 1, 7) AS ano_mes,
        SUBSTR(d, 1, 7) || '-01' AS mes_inicio,
        'T' || ((CAST(SUBSTR(d, 6, 2) AS INT) + 2) / 3) AS trimestre,
        (CAST(STRFTIME('%w', d) AS INT) + 6) % 7 + 1 AS dia_semana,
        CASE CAST(STRFTIME('%w', d) AS INT)
            WHEN 0 THEN 'domingo'       WHEN 1 THEN 'segunda-feira'
            WHEN 2 THEN 'terça-feira'   WHEN 3 THEN 'quarta-feira'
            WHEN 4 THEN 'quinta-feira'  WHEN 5 THEN 'sexta-feira'
            ELSE 'sábado'
        END AS nome_dia
    FROM dias
)
SELECT
    d,
    ano,
    mes,
    nome_mes,
    SUBSTR(nome_mes, 1, 3) AS mes_abrev,
    ano_mes,
    mes_inicio,
    trimestre,
    dia_semana,
    nome_dia,
    CASE WHEN dia_semana >= 6 THEN 'Sim' ELSE 'Não' END AS fim_de_semana,
    -- Feriados provisórios definidos em lst_Feriados da Etapa 3 (13 datas)
    CASE WHEN d IN (
        '2026-01-01', '2026-02-16', '2026-02-17', '2026-04-03',
        '2026-04-21', '2026-05-01', '2026-06-04', '2026-09-07',
        '2026-10-12', '2026-11-02', '2026-11-15', '2026-11-20',
        '2026-12-25'
    ) THEN 'Sim' ELSE 'Não' END AS feriado
FROM base;

-- 2) cidades (25 localidades/regiões)
INSERT INTO cidades (cidade, uf, local_origem, precisao, chave_local)
SELECT
    TRIM(Cidade),
    TRIM(UF),
    TRIM(Local_Origem),
    TRIM(Precisao),
    TRIM(Chave_Local)
FROM stg_cidades;

-- 3) cargos_referencia (17 cargos CBO / Novo CAGED)
INSERT INTO cargos_referencia (
    id_cargo, cargo_referencia, cbo, area,
    salario_p25, salario_medio, salario_p75, salario_teto,
    fonte, data_referencia, indice_medio_vs_brasil, indice_p25_vs_brasil
)
SELECT
    CAST(TRIM(id_cargo) AS INT),
    TRIM(cargo_referencia),
    TRIM(cbo),
    TRIM(area),
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_p25),   'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_medio), 'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_p75),   'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_teto),  'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    TRIM(fonte),
    CASE
        WHEN INSTR(TRIM(data_referencia), '/') > 0
            THEN SUBSTR(TRIM(data_referencia), 7, 4) || '-' || SUBSTR(TRIM(data_referencia), 4, 2) || '-' || SUBSTR(TRIM(data_referencia), 1, 2)
        ELSE SUBSTR(TRIM(data_referencia), 1, 10)
    END,
    CAST(REPLACE(REPLACE(TRIM(indice_medio_vs_brasil), 'x', ''), ',', '.') AS DECIMAL(6,2)),
    CAST(REPLACE(REPLACE(TRIM(indice_p25_vs_brasil),   'x', ''), ',', '.') AS DECIMAL(6,2))
FROM stg_cargos_referencia;

-- 4) vagas (1.362 vagas aceitas)
INSERT INTO vagas (
    id_vaga, titulo_vaga, area, empresa, modelo_trabalho,
    cidade, uf, data_publicacao, dia_semana_publicacao,
    salario_medio, indice_medio_vs_brasil_ajustado
)
SELECT
    CAST(TRIM(ID_Vaga) AS BIGINT),
    TRIM(Titulo_Vaga),
    TRIM(area),
    TRIM(Empresa),
    TRIM(Modelo_Trabalho),
    TRIM(Cidade),
    TRIM(UF),
    CASE
        WHEN INSTR(TRIM(Data_Publicacao), '/') > 0
            THEN SUBSTR(TRIM(Data_Publicacao), 7, 4) || '-' || SUBSTR(TRIM(Data_Publicacao), 4, 2) || '-' || SUBSTR(TRIM(Data_Publicacao), 1, 2)
        ELSE SUBSTR(TRIM(Data_Publicacao), 1, 10)
    END,
    TRIM(Dia_SemanaPublicacao),
    CAST(REPLACE(REPLACE(REPLACE(REPLACE(TRIM(salario_medio), 'R$', ''), ' ', ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(TRIM(Indice_medio_vs_brasil_ajustado), ',', '.') AS DECIMAL(6,2))
FROM stg_vagas;

-- 5) cargos_vinculados (1.362 vínculos correspondentes às vagas aceitas em vagas)
INSERT INTO cargos_vinculados (id_vaga, cargo_raw, id_cargo, chave_cargo)
SELECT
    CAST(TRIM(cv.id_vaga) AS BIGINT),
    TRIM(cv.Cargos),
    CAST(NULLIF(TRIM(cv.id_cargo), '') AS INT),
    TRIM(cv.Chave_Cargo)
FROM stg_cargos_vinculados cv
WHERE CAST(TRIM(cv.id_vaga) AS BIGINT) IN (SELECT id_vaga FROM vagas);