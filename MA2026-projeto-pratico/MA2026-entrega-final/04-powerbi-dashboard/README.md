# Etapa V — Dashboard no Power BI (VagaRadar)

## Objetivo
Painel executivo e interativo de três páginas principais (mais detalhamento por cidade, dica de ferramenta e página oculta de conferência) que responde à pergunta central do projeto **VagaRadar**: como evoluem as publicações de vagas de TI em São Paulo ao longo de 2026, quais cargos e áreas concentram a maior demanda e remuneração frente ao referencial brasileiro (Novo CAGED/MTE), e como o trabalho remoto se distribui entre municípios e dias da semana.

## Fonte e Conexão
* **Banco:** `../../MA2026-entrega-parcial/05-sql/vagaradar.db` (SQLite)
* **Driver e DSN:** SQLite3 ODBC Driver (64 bits); DSN de usuário `Vagaradar`; parâmetro `pConexaoODBC = "dsn=Vagaradar"`
* **Camada importada:** views `dim_cargo`, `dim_cidade`, `dim_tempo` e `fato_vagas` (via `Odbc.Query` com tipagem `"en-US"`)
* **Modo de armazenamento:** Importar. Nenhum dado digitado manualmente no Power BI.

## Modelo
* **4 tabelas** (`fato_vagas`, `dim_cargo`, `dim_cidade`, `dim_tempo`) + tabela dedicada `_Medidas` organizada em pastas de exibição.
* **3 relacionamentos** (`R1`, `R2`, `R3`), todos ativos, `N:1` com filtro em direção única (`dim_*` → `fato_vagas`).
* `dim_tempo` marcada como **Tabela de Datas** (`data`), com `nome_mes` e `mes_abrev` classificados por `mes`, `nome_dia` classificado por `dia_semana` e hierarquia `Calendário` (`ano` → `trimestre` → `nome_mes` → `data`).
* Diagrama: `docs/diagrama_modelo.png`

## Batimento (Etapa III × Etapa IV SQL × Power BI)

| Indicador | Etapa III (Power Pivot) | Etapa IV (SQLite `K4`/`C*`) | Power BI (DAX) | Diferença |
| :--- | ---: | ---: | ---: | ---: |
| Vagas Postadas | 1.362 | 1.362 | 1.362 | 0 |
| Salário Médio de TI | R$ 10.273,79 | R$ 10.273,79 | R$ 10.273,79 | 0 |
| Salário Médio Brasil | R$ 3.723,90 | R$ 3.723,91 *(view)* / 3.723,90 *(exato)* | R$ 3.723,90 | 0 |
| Qtd Vagas Remotas | 76 | 76 | 76 | 0 |
| % Vagas Remotas | 5,6% | 5,6% | 5,6% | 0 |
| Vagas Presenciais (`On-Site`) | 1.254 | 1.254 | 1.254 | 0 |
| Vagas Híbridas (`Hybrid`) | 32 | 32 | 32 | 0 |
| Cargos de Referência (`dim_cargo`) | 17 | 17 | 17 | 0 |
| Cidades / Regiões (`dim_cidade`) | 25 | 25 | 25 | 0 |
| Dias no Calendário (`dim_tempo`) | 365 | 365 | 365 | 0 |

## Decisões Registradas
* **Fonte única via views:** A view `fato_vagas` já consolida `vagas` e `cargos_vinculados` via `LEFT JOIN`, eliminando tabela ponte no Power BI e mantendo esquema estrela puro.
* **Tipagem com localidade `"en-US"` e `CAST`:** Aplicada em todas as consultas M (`Table.TransformColumnTypes(..., ..., "en-US")`) para evitar distorção de ponto decimal vindo do SQLite (`3.68` → `368`), combinada com `CAST(id_vaga AS TEXT)` na consulta `fato_vagas` para evitar retorno `[Binary]` de `BIGINT` no driver SQLite3 ODBC.
* **Ranking DAX com `DENSE`:** `[Ranking Cargo]` usa `RANKX(..., DESC, DENSE)`; na validação `V-C1`, o desempate segue `dim_cargo[id_cargo] ASC` para reproduzir exatamente o `ORDER BY qtd_vagas DESC, cr.id_cargo` da consulta `C1`.
* **Visuais geográficos:** Utilizado gráfico de barras horizontais por `dim_cidade[cidade]` como visual principal de localização (pois a dimensão inclui macrorregiões agregadas como `Não informada (Grande SP)` e `Não informada (RM Campinas)` sem coordenadas pontuais únicas).

## Pendências Herdadas
* **Vaga sem classificação CBO (`id_vaga = 4464697734`):** A vaga *"Lead Ai Engineer – Python - Remote Work | Ref#304158"* (BairesDev) possui `cargo_raw = "Lead"` e `id_cargo = NULL` desde a Etapa II; aparece como `(Em branco)` apenas quando cruzada por `dim_cargo[cargo_referencia]`, sendo sinalizada explicitamente pela medida `[Conf Vagas sem Classificacao CBO] = 1`.
* **Auditoria de descarte (`Rejeitados`):** Os `161` registros rejeitados (`129` sem cargo identificável e `32` fora do recorte de 2026) permanecem auditados na Etapa II e não são carregados no banco nem no painel.