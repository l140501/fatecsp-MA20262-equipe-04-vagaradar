PRAGMA foreign_keys = ON;

-- ============================================================================
-- 1. LIMPEZA (ordem inversa das dependências de chave estrangeira)
-- ============================================================================
DROP TABLE IF EXISTS cargos_vinculados;
DROP TABLE IF EXISTS vagas;
DROP TABLE IF EXISTS indicadores_municipio;
DROP TABLE IF EXISTS cargos_referencia;
DROP TABLE IF EXISTS cidades;
DROP TABLE IF EXISTS calendario;

DROP TABLE IF EXISTS stg_vagas;
DROP TABLE IF EXISTS stg_cargos_referencia;
DROP TABLE IF EXISTS stg_cargos_vinculados;
DROP TABLE IF EXISTS stg_cidades;

-- ============================================================================
-- 2. TABELAS PRINCIPAIS DO MODELO RELACIONAL
-- ============================================================================
CREATE TABLE calendario (
    data            TEXT    PRIMARY KEY CHECK (length(data) = 10),
    ano             INTEGER NOT NULL CHECK (ano = 2026),
    mes             INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12),
    nome_mes        TEXT    NOT NULL,
    mes_abrev       TEXT    NOT NULL,
    ano_mes         TEXT    NOT NULL,
    trimestre       TEXT    NOT NULL,
    dia             INTEGER NOT NULL CHECK (dia BETWEEN 1 AND 31),
    dia_semana      INTEGER NOT NULL CHECK (dia_semana BETWEEN 1 AND 7),
    nome_dia        TEXT    NOT NULL,
    eh_fim_semana   INTEGER NOT NULL CHECK (eh_fim_semana IN (0, 1))
);

CREATE TABLE cidades (
    cidade          TEXT    PRIMARY KEY,
    uf              TEXT    NOT NULL CHECK (length(uf) = 2),
    precisao        TEXT    NOT NULL CHECK (precisao IN ('Cidade', 'Região')),
    local_origem    TEXT    NOT NULL,
    chave_local     TEXT    NOT NULL UNIQUE
);

CREATE TABLE cargos_referencia (
    id_cargo                INTEGER PRIMARY KEY,
    cargo_referencia        TEXT    NOT NULL UNIQUE,
    cbo                     TEXT    NOT NULL,
    area                    TEXT    NOT NULL,
    salario_p25             DECIMAL(10,2) NOT NULL CHECK (salario_p25 > 0),
    salario_medio           DECIMAL(10,2) NOT NULL CHECK (salario_medio >= salario_p25),
    salario_p75             DECIMAL(10,2) NOT NULL CHECK (salario_p75 >= salario_medio),
    salario_teto            DECIMAL(10,2) NOT NULL CHECK (salario_teto >= salario_p75),
    fonte                   TEXT    NOT NULL,
    data_referencia         TEXT    NOT NULL,
    indice_medio_vs_brasil  DECIMAL(6,2)  NOT NULL CHECK (indice_medio_vs_brasil > 0),
    indice_p25_vs_brasil    DECIMAL(6,2)  NOT NULL CHECK (indice_p25_vs_brasil > 0)
);

CREATE TABLE vagas (
    id_vaga                         INTEGER PRIMARY KEY,
    titulo_vaga                     TEXT    NOT NULL,
    area                            TEXT    NOT NULL,
    empresa                         TEXT    NOT NULL,
    modelo_trabalho                 TEXT    NOT NULL CHECK (modelo_trabalho IN ('On-Site', 'Hybrid', 'Remote')),
    cidade                          TEXT    NOT NULL REFERENCES cidades(cidade),
    uf                              TEXT    NOT NULL CHECK (length(uf) = 2),
    data_publicacao                 TEXT    NOT NULL REFERENCES calendario(data),
    dia_semana_publicacao           TEXT    NOT NULL,
    salario_medio                   DECIMAL(10,2) NOT NULL CHECK (salario_medio > 0),
    indice_medio_vs_brasil_ajustado DECIMAL(6,2)  NOT NULL CHECK (indice_medio_vs_brasil_ajustado > 0),
    arquivo_origem                  TEXT    NOT NULL,
    linha_origem                    INTEGER NOT NULL CHECK (linha_origem > 0)
);

CREATE TABLE cargos_vinculados (
    id_vaga         INTEGER PRIMARY KEY REFERENCES vagas(id_vaga) ON DELETE CASCADE,
    cargo_original  TEXT    NOT NULL,
    id_cargo        INTEGER REFERENCES cargos_referencia(id_cargo),
    chave_cargo     TEXT    NOT NULL
);

-- ============================================================================
-- 3. ÍNDICES DE APOIO ÀS CONSULTAS ANALÍTICAS E JUNÇÕES
-- ============================================================================
CREATE INDEX idx_vagas_data       ON vagas(data_publicacao);
CREATE INDEX idx_vagas_cidade     ON vagas(cidade);
CREATE INDEX idx_vagas_area       ON vagas(area);
CREATE INDEX idx_vagas_modelo     ON vagas(modelo_trabalho);
CREATE INDEX idx_vinculos_cargo   ON cargos_vinculados(id_cargo);

-- ============================================================================
-- 4. TABELAS DE STAGING (recebem os CSVs brutos exportados da Etapa 2)
-- ============================================================================
CREATE TABLE stg_vagas (
    ID_Vaga                         TEXT,
    Titulo_Vaga                     TEXT,
    area                            TEXT,
    Empresa                         TEXT,
    Modelo_Trabalho                 TEXT,
    Cidade                          TEXT,
    UF                              TEXT,
    Data_Publicacao                 TEXT,
    Dia_SemanaPublicacao            TEXT,
    salario_medio                   TEXT,
    Indice_medio_vs_brasil_ajustado TEXT,
    Arquivo_Origem                  TEXT,
    Linha_Origem                    TEXT
);

CREATE TABLE stg_cargos_referencia (
    id_cargo                TEXT,
    cargo_referencia        TEXT,
    cbo                     TEXT,
    area                    TEXT,
    salario_p25             TEXT,
    salario_medio           TEXT,
    salario_p75             TEXT,
    salario_teto            TEXT,
    fonte                   TEXT,
    data_referencia         TEXT,
    indice_medio_vs_brasil  TEXT,
    indice_p25_vs_brasil    TEXT
);

CREATE TABLE stg_cargos_vinculados (
    id_vaga     TEXT,
    Cargos      TEXT,
    id_cargo    TEXT,
    Chave_Cargo TEXT
);

CREATE TABLE stg_cidades (
    Local_Origem    TEXT,
    Cidade          TEXT,
    UF              TEXT,
    Precisao        TEXT,
    Chave_Local     TEXT
);