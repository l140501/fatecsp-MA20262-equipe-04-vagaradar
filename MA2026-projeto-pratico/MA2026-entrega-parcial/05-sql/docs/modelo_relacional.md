# Modelo relacional -- vagaradar.db (SQLite)

Origem: `MA2026-entrega-parcial/02-powerquery/Vagaradar_02_PowerQuery.xlsx`, exportada em `csv/` (`fVagas.csv`, `CargosReferencia.csv`, `CargosVinculados.csv`, `Cidades.csv`). Nenhum dado é digitado nesta etapa.

Scripts, na ordem: `vagaradar_ddl.sql` -> (importar CSVs para `stg_*`) -> `vagaradar_carga.sql` -> `vagaradar_views.sql` -> `vagaradar_conferencia.sql`

---

## Tabelas

| Tabela | Papel | Grão (1 linha =) | PK | FKs | Linhas |
|---|---|---|---|---|---|
| `cidades` | dimensão | cidade ou macrorregião (SP) | `cidade` | -- | 25 |
| `cargos_referencia` | dimensão | cargo de referência CBO/CAGED | `id_cargo` | -- | 17 |
| `calendario` | dimensão | dia (01/01 a 31/12/2026) | `data` | -- | 365 |
| `vagas` | fato | vaga de TI aceita | `id_vaga` | `cidade`, `data_publicacao` | 1.362 |
| `cargos_vinculados` | fato / vínculo | cargo normalizado da vaga aceita | `id_vaga` | `id_vaga`, `id_cargo` | 1.362 |

* **Tabelas de staging (`stg_*`):** `stg_vagas` (1.362), `stg_cargos_referencia` (17), `stg_cargos_vinculados` (1.501) e `stg_cidades` (25), todas com colunas `TEXT` para ingestão fiel dos CSVs antes da conversão de tipos e validação das restrições.
* **Integridade referencial:** ativa via `PRAGMA foreign_keys = ON;`, com restrições nomeadas (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL` e `CHECK`).

---

## Relacionamentos (integridade referencial ativa)

| # | Lado N / Filho (FK) | Lado 1 / Pai (PK) | Cardinalidade e Regra |
|---|---|---|---|
| R1 | `cargos_vinculados[id_vaga]` | `vagas[id_vaga]` | 1:1 (`PK` e `FK` com `ON DELETE CASCADE`; filtra apenas as 1.362 vagas aceitas) |
| R2 | `vagas[cidade]` | `cidades[cidade]` | N:1 (`NOT NULL`; toda vaga pertence a uma cidade ou região cadastrada) |
| R3 | `vagas[data_publicacao]` | `calendario[data]` | N:1 (`NOT NULL`; data ISO `YYYY-MM-DD` dentro de 2026) |
| R4 | `cargos_vinculados[id_cargo]` | `cargos_referencia[id_cargo]` | N:1 (aceita `NULL` para preservar a vaga `4464697734`, pendente de classificação) |

---

## Views para o Power BI (Etapa 7)

Camada analítica em esquema estrela (`vagaradar_views.sql`) que reconstrói o modelo da Etapa 3 sem duplicar armazenamento:

* **`dim_cidade`** (`cidade`, `uf`, `precisao`, `local_origem`, `chave_local`) — grão: cidade/região (25 linhas; PK `cidade`).
* **`dim_cargo`** (`id_vaga`, `cargo_original`, `chave_cargo`, `id_cargo`, `cargo_referencia`, `cbo`, `area_cbo`, `cbo_salario_p25`, `cbo_salario_medio`, `cbo_salario_p75`, `cbo_salario_teto`, `cbo_indice_brasil`) — grão: vínculo da vaga aceita consolidado com CBO/CAGED via `LEFT JOIN` (1.362 linhas; PK `id_vaga`).
* **`dim_tempo`** (`data`, `ano`, `mes`, `nome_mes`, `mes_abrev`, `ano_mes`, `trimestre`, `dia`, `dia_semana`, `nome_dia`, `eh_fim_semana`) — grão: dia (365 linhas; PK `data`).
* **`fato_vagas`** (`id_vaga`, `titulo_vaga`, `area`, `empresa`, `modelo_trabalho`, `cidade`, `uf`, `data`, `salario_medio`, `indice_medio_vs_brasil_ajustado`, `salario_brasil_estimado`, `flag_remoto`, `id_cargo`) — grão: vaga aceita (1.362 linhas; FKs `id_vaga`, `cidade`, `data`, `id_cargo`).

---

## Mapeamento Etapa 2 -> Banco (Dicionário de Dados)

| Etapa 2 (`tabela[coluna]`) | Banco (`tabela.coluna`) | Regra / Tipo SQLite |
|---|---|---|
| `fVagas[ID_Vaga]` | `vagas.id_vaga` e `cargos_vinculados.id_vaga` | `INTEGER PRIMARY KEY` (`ON DELETE CASCADE` no vínculo) |
| `fVagas[Titulo_Vaga]`, `[area]`, `[Empresa]` | `vagas.titulo_vaga`, `.area`, `.empresa` | `TEXT NOT NULL` |
| `fVagas[Modelo_Trabalho]` | `vagas.modelo_trabalho` | `TEXT NOT NULL`, `CHECK (modelo_trabalho IN ('On-Site', 'Hybrid', 'Remote'))` |
| `fVagas[Cidade]` | `vagas.cidade` | `TEXT NOT NULL`, `REFERENCES cidades(cidade)` |
| `fVagas[UF]` | `vagas.uf` | `TEXT NOT NULL`, `CHECK (length(uf) = 2)` |
| `fVagas[Data_Publicacao]` | `vagas.data_publicacao` | `TEXT NOT NULL`, formato ISO `YYYY-MM-DD`, `REFERENCES calendario(data)` |
| `fVagas[Dia_SemanaPublicacao]` | `vagas.dia_semana_publicacao` | `TEXT NOT NULL` |
| `fVagas[salario_medio]` | `vagas.salario_medio` | `DECIMAL(10,2) NOT NULL`, `CHECK (salario_medio > 0)` |
| `fVagas[Indice_medio_vs_brasil_ajustado]` | `vagas.indice_medio_vs_brasil_ajustado` | `DECIMAL(6,2) NOT NULL`, `CHECK (indice_medio_vs_brasil_ajustado > 0)` |
| `fVagas[Arquivo_Origem]`, `[Linha_Origem]` | `vagas.arquivo_origem`, `.linha_origem` | `TEXT NOT NULL` e `INTEGER NOT NULL CHECK (linha_origem > 0)` (rastreabilidade) |
| `CargosReferencia[*]` | `cargos_referencia.*` | `id_cargo` (`INTEGER PK`), `cargo_referencia` (`UNIQUE`), faixas salariais `DECIMAL(10,2)` |
| `CargosVinculados[*]` | `cargos_vinculados.*` | `id_vaga` (`INTEGER PK/FK`), `id_cargo` (`INTEGER FK` nullable), `cargo_original`, `chave_cargo` |
| `Cidades[*]` | `cidades.*` | `cidade` (`TEXT PK`), `precisao` (`CHECK IN ('Cidade', 'Região')`), `chave_local` (`UNIQUE`) |
| `dCalendario` (Etapa 3) | `calendario.*` | Gerada via CTE recursiva (`2026-01-01` a `2026-12-31`, 365 dias) |
| `Rejeitados` | -- (não carregada) | Auditoria de descarte (161 linhas) permanece na Etapa 2; o banco persiste apenas registros aceitos |

---

## Correspondência Etapa 3 -> Banco (Views para DAX na Etapa 7)

| Etapa 3 (`Tabela[Coluna]`) | View SQLite (`view.coluna`) | Observação para a Etapa 7 (Power BI) |
|---|---|---|
| `fVagas[ID_Vaga]` | `fato_vagas.id_vaga` | Chave da fato e relacionamento 1:1 com `dim_cargo[id_vaga]` |
| `fVagas[Data_Publicacao]` | `fato_vagas.data` | Relacionamento N:1 com `dim_tempo[data]` (tipar como `Data` no Power Query) |
| `fVagas[Cidade]` | `fato_vagas.cidade` | Relacionamento N:1 com `dim_cidade[cidade]` |
| `fVagas[Modelo_Trabalho]` | `fato_vagas.modelo_trabalho` | Eixo de regime (`On-Site`, `Hybrid`, `Remote`) |
| `fVagas[salario_medio]` | `fato_vagas.salario_medio` | Base da medida `[Salário Médio de TI]` (`R$ 10.273,79`) |
| `fVagas[Salario_Brasil_Estimado]` *(calculada)* | `fato_vagas.salario_brasil_estimado` | Recalculada na view (`salario_medio / indice_medio_vs_brasil_ajustado`) |
| `fVagas[Flag_Remoto]` *(calculada)* | `fato_vagas.flag_remoto` | Recalculada na view (`1` quando `Remote`, `0` caso contrário; soma `76`) |
| `CargosVinculados[Cargos]` | `dim_cargo.cargo_original` | Título normalizado extraído da vaga |
| `CargoReferencia[cargo_referencia]` | `dim_cargo.cargo_referencia` | Já consolidado em `dim_cargo` via `LEFT JOIN` (`'Não classificado'` se nulo) |
| `CargoReferencia[salario_medio]` | `dim_cargo.cbo_salario_medio` | Referência salarial oficial Novo CAGED / MTE |
| `Cidades[Cidade]`, `[Precisao]` | `dim_cidade.cidade`, `.precisao` | Atributos geográficos da dimensão de localidades |
| `dCalendario[Data]`, `[MesAbrev]`, `[DiaSemana]` | `dim_tempo.data`, `.mes_abrev`, `.dia_semana` | Atributos temporais da dimensão de datas |

---

![Diagrama entidade-relacionamento](diagrama_er.png)