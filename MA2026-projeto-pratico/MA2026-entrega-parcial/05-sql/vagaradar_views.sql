-- vagaradar_views.sql — camada analítica em estrela para o Power BI (Etapa 5)

DROP VIEW IF EXISTS fato_vagas;
DROP VIEW IF EXISTS dim_tempo;
DROP VIEW IF EXISTS dim_cargo;
DROP VIEW IF EXISTS dim_cidade;

CREATE VIEW dim_cidade AS
SELECT
    cidade,
    uf,
    local_origem,
    precisao,
    chave_local
FROM cidades;

CREATE VIEW dim_cargo AS
SELECT
    id_cargo,
    cargo_referencia,
    cbo,
    area,
    salario_p25,
    salario_medio AS salario_medio_caged,
    salario_p75,
    salario_teto,
    fonte,
    data_referencia,
    indice_medio_vs_brasil,
    indice_p25_vs_brasil
FROM cargos_referencia;

CREATE VIEW dim_tempo AS
SELECT
    data,
    ano,
    mes,
    nome_mes,
    mes_abrev,
    ano_mes,
    mes_inicio,
    trimestre,
    dia_semana,
    nome_dia,
    fim_de_semana,
    feriado
FROM calendario;

-- Grão: uma vaga publicada (equivalente a fVendas + CargosVinculados da Etapa 3)
CREATE VIEW fato_vagas AS
SELECT
    v.id_vaga,
    v.titulo_vaga,
    v.area,
    v.empresa,
    v.modelo_trabalho,
    v.cidade,
    v.uf,
    v.data_publicacao AS data,
    v.dia_semana_publicacao,
    cv.id_cargo,
    cv.cargo_raw,
    v.salario_medio,
    v.indice_medio_vs_brasil_ajustado,
    ROUND(v.salario_medio / NULLIF(v.indice_medio_vs_brasil_ajustado, 0), 2) AS salario_brasil_estimado,
    CASE WHEN v.modelo_trabalho = 'Remote' THEN 1 ELSE 0 END AS flag_remoto
FROM vagas v
LEFT JOIN cargos_vinculados cv ON cv.id_vaga = v.id_vaga;