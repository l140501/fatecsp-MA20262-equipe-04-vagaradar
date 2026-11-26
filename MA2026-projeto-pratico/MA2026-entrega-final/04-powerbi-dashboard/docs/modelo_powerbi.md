# Modelo Power BI — VagaRadar_Dashboard.pbix (Etapa V)

## Arquitetura (Esquema Estrela)

Fonte única: `MA2026-entrega-parcial/05-sql/vagaradar.db` (SQLite), consumida exclusivamente pelas 4 views da camada analítica via parâmetro `pConexaoODBC = "dsn=Vagaradar"`.

| Tabela no Modelo | View SQLite | Papel | Grão (1 linha =) | PK | Linhas |
| :--- | :--- | :--- | :--- | :--- | ---: |
| `fato_vagas` | `fato_vagas` | Fato | Vaga de TI aceita | `id_vaga` | 1.362 |
| `dim_cargo` | `dim_cargo` | Dimensão | Cargo de referência CBO / Novo CAGED | `id_cargo` | 17 |
| `dim_cidade` | `dim_cidade` | Dimensão | Cidade ou macrorregião de SP | `cidade` | 25 |
| `dim_tempo` | `dim_tempo` | Dimensão (Tabela de Datas) | Dia do calendário (2026) | `data` | 365 |
| `_Medidas` | *(tabela local)* | Medidas DAX | Sem relacionamento (organizada em pastas) | — | — |

## Relacionamentos (todos ativos, N:1, filtro em direção única)

| # | Lado N (Fato / FK) | Lado 1 (Dimensão / PK) | Cardinalidade | Direção | Observação |
| :--- | :--- | :--- | :--- | :--- | :--- |
| R1 | `fato_vagas[id_cargo]` | `dim_cargo[id_cargo]` | Muitos para um (`*:1`) | Única | 1 vaga (`4464697734`) tem `id_cargo` nulo (pendência da Etapa 2) |
| R2 | `fato_vagas[cidade]` | `dim_cidade[cidade]` | Muitos para um (`*:1`) | Única | 100% das 1.362 vagas vinculadas |
| R3 | `fato_vagas[data]` | `dim_tempo[data]` | Muitos para um (`*:1`) | Única | `dim_tempo` marcada como Tabela de Datas |

## Correspondência Etapa III (Power Pivot) → Etapa IV (SQLite) → Etapa V (Power BI)

| Etapa III (`Tabela[Coluna]`) | Etapa IV (`view.coluna`) | Etapa V (`Tabela[Coluna]`) |
| :--- | :--- | :--- |
| `fVagas[ID_Vaga]` | `fato_vagas.id_vaga` | `fato_vagas[id_vaga]` *(oculta)* |
| `fVagas[Data_Publicacao]` | `fato_vagas.data` | `fato_vagas[data]` *(oculta)* |
| `fVagas[Cidade]` | `fato_vagas.cidade` | `fato_vagas[cidade]` *(oculta)* |
| `CargosVinculados[id_cargo]` | `fato_vagas.id_cargo` | `fato_vagas[id_cargo]` *(oculta)* |
| `CargosVinculados[Cargos]` | `fato_vagas.cargo_raw` | `fato_vagas[cargo_raw]` |
| `fVagas[Modelo_Trabalho]` | `fato_vagas.modelo_trabalho` | `fato_vagas[modelo_trabalho]` |
| `fVagas[salario_medio]` | `fato_vagas.salario_medio` | `fato_vagas[salario_medio]` *(oculta; usada nas medidas)* |
| `fVagas[Indice_medio_vs_brasil_ajustado]` | `fato_vagas.indice_medio_vs_brasil_ajustado` | `fato_vagas[indice_medio_vs_brasil_ajustado]` *(oculta)* |
| `CargoReferencia[cargo_referencia]` | `dim_cargo.cargo_referencia` | `dim_cargo[cargo_referencia]` |
| `CargoReferencia[salario_medio]` | `dim_cargo.salario_medio_caged` | `dim_cargo[salario_medio_caged]` |
| `Cidades[Cidade]`, `[Precisao]` | `dim_cidade.cidade`, `.precisao` | `dim_cidade[cidade]`, `dim_cidade[precisao]` |
| `dCalendario[Data]`, `[NomeMes]`, `[Mes]` | `dim_tempo.data`, `.nome_mes`, `.mes` | `dim_tempo[data]`, `dim_tempo[nome_mes]`, `dim_tempo[mes]` |

![Diagrama do modelo](diagrama_modelo.png)