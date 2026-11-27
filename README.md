# VagaRadar -- Análise e BI de Vagas de Emprego em Tecnologia

O **VagaRadar** é um projeto completo de Business Intelligence desenvolvido para a disciplina de Microinformática Aplicada (FATEC São Paulo). O objetivo do projeto é estruturar, higienizar e analisar dados de vagas de emprego na área de TI, transformando registros brutos em um modelo relacional robusto para análises salariais, distribuição geográfica e tendências de recrutamento.

## 📂 Estrutura do Repositório

O repositório está organizado segundo o padrão acadêmico exigido para as entregas parciais e finais da disciplina:

```
.
├── README.md                                        # Documentação principal do repositório
└── MA2026-projeto-pratico/
    │
    ├── MA2026-entrega-parcial/                      # Diretório com a entrega parcial do projeto
    │   │
    │   ├── dados_brutos/                            # Arquivos brutos originais (não alterados)
    │   │   ├── vagas/                               # Arquivos fonte de vagas de emprego
    │   │   │   ├── Bruto_jobs_dados.xlsx            # Vagas da área de dados (776 linhas)
    │   │   │   └── Bruto_jobs_dev.xlsx              # Vagas da área de desenvolvimento (747 linhas)
    │   │   └── Cadastro.xlsx                        # Cadastros de referência (cargos CBO, de-para de cidades e vínculos)
    │   │
    │   ├── 01_excel/                                # Etapa 1: Carga inicial e análises preliminares
    │   │   └── VagaRadar_01_Excel.xlsx              # Abas Bruto, Tratado, Cadastros e Auditoria
    │   │
    │   ├── 02-powerquery/                           # Etapa 2: ETL e Tratamento no Power Query
    │   │   ├── README.md                            # Documentação técnica e regras da Etapa 2
    │   │   ├── Vagaradar_02_PowerQuery.xlsx         # Planilha contendo o processo de ETL em M
    │   │   ├── dados_limpos/
    │   │   │   └── fVagas.csv                       # Exportação da tabela fato higienizada
    │   │   ├── evidencias/                          # Evidências de conferência e reconciliação
    │   │   │   ├── Painel de Consultas.png          # Painel com todas as consultas M
    │   │   │   ├── Etapa Aplicada - fVagas.png      # Etapas aplicadas da tabela fato
    │   │   │   ├── Etapa Aplicada - Conf_Colunas.png
    │   │   │   ├── Etapa Aplicada - Conf_Motivos.png
    │   │   │   └── Etapa Aplicada - Conf_Reconciliacao.png
    │   │   └── scripts_m/                           # Scripts em Código M (.pq)
    │   │       ├── ArquivoCadastro.pq               # Leitura da planilha de cadastros
    │   │       ├── Vagas_Bruto.pq                   # Leitura combinada dos arquivos brutos de vagas
    │   │       ├── fVagas.pq                        # Tabela fato com as vagas higienizadas
    │   │       ├── rejeitados.pq                    # Linhas brutas descartadas no tratamento
    │   │       ├── CargosReferencia.pq              # Dimensão de cargos de referência (CBO)
    │   │       ├── CargosVinculados.pq              # Vínculo título da vaga → cargo de referência
    │   │       ├── DeParaCidades.pq                 # De-para de cidades e UFs
    │   │       ├── DeParaColunas.pq                 # De-para de nomes de colunas
    │   │       ├── ColunasAlvo.pq                   # Colunas oficiais esperadas no modelo
    │   │       ├── ListaAreas.pq                    # Domínio de áreas profissionais
    │   │       ├── ListaModeloDeTrabalho.pq         # Domínio de modelos de trabalho
    │   │       ├── fnData.pq                        # Função de conversão e validação de datas
    │   │       ├── fnLerPlanilha.pq                 # Função de leitura dinâmica de abas
    │   │       ├── fnLerVagas.pq                    # Função de leitura estruturada das vagas
    │   │       ├── fnPadronizarColunas.pq           # Função de padronização de cabeçalhos
    │   │       ├── fnValorOficial.pq                # Função de remoção de acentos e caracteres especiais
    │   │       ├── Conf_Colunas.pq                  # Conferência das colunas carregadas
    │   │       ├── Conf_Motivos.pq                  # Agrupamento dos motivos de rejeição
    │   │       └── Conf_Reconciliacao.pq            # Reconciliação lidas = aceitas + rejeitadas
    │   │
    │   ├── 03-powerpivot/                           # Etapa 3: Modelagem Relacional e DAX
    │   │   ├── README.md                            # Documentação técnica e instruções da Etapa 3
    │   │   ├── VagaRadar_03_PowerPivot.xlsx         # Modelo de Dados relacional e Tabelas Dinâmicas
    │   │   ├── dax/
    │   │   │   └── medidas_preliminares.dax         # Backup das fórmulas DAX
    │   │   ├── docs/                                # Documentação formal do modelo relacional
    │   │   │   ├── modelo_relacional.md             # Tabelas, chaves, grão e relacionamentos
    │   │   │   └── diagrama_modelo.png              # Diagrama do modelo estrela
    │   │   ├── evidencias/                          # Capturas de tela de evidências
    │   │   │   ├── diagrama_modelo.png              # Exibição de diagrama do Power Pivot
    │   │   │   ├── gerenciar_relacoes.png           # Relacionamentos do modelo
    │   │   │   ├── gerenciar_medidas.png            # Medidas DAX criadas
    │   │   │   ├── conferencia.png                  # Aba Conferência com diferença zero
    │   │   │   ├── validacao_VagasPostadas.png
    │   │   │   ├── validacao_SalarioMedio.png
    │   │   │   ├── validacao_VagasRemotas.png
    │   │   │   └── validacao_VagasDiaSemana.png
    │   │   └── scripts_m/                           # Scripts em Código M da Etapa 3
    │   │       ├── pArquivoEtapa2.pq                # Parâmetro com o caminho da planilha da Etapa 2
    │   │       ├── cad_Etapa2.pq                    # Leitura da planilha da Etapa 2
    │   │       ├── fVagas.pq                        # Tabela fato
    │   │       ├── CargosReferencia.pq              # Dimensão de cargos de referência
    │   │       ├── CargosVinculados.pq              # Vínculo vaga → cargo
    │   │       ├── Cidades.pq                       # Dimensão de cidades
    │   │       ├── Rejeitados.pq                    # Tabela de auditoria (oculta)
    │   │       ├── dCalendario.pq                   # Dimensão calendário (2026)
    │   │       └── lst_Feriados.pq                  # Lista de feriados de 2026
    │   │
    │   ├── 04-documentacao/                         # Documentação da entrega parcial
    │   │
    │   └── 05-sql/                                  # Etapa 5: Banco de Dados Relacional SQLite
    │       ├── README.MD                            # Documentação técnica da Etapa 5
    │       ├── vagaradar.db                         # Banco SQLite populado e validado
    │       ├── vagaradar_ddl.sql                    # Criação das tabelas, índices e tabelas staging
    │       ├── vagaradar_carga.sql                  # Carga limpa e tipada (staging → modelo)
    │       ├── vagaradar_views.sql                  # Views estrela (dim_cidade, dim_cargo, dim_tempo, fato_vagas)
    │       ├── vagaradar_consultas.sql              # Consultas analíticas C1 a C5
    │       ├── vagaradar_conferencia.sql            # Consultas de auditoria e reconciliação K1 a K4
    │       ├── vagaradar_diagnostico.sql            # Consultas auxiliares de auditoria pré-carga
    │       ├── csv/                                 # CSVs de entrada e resultados das consultas
    │       │   ├── fvagas.csv                       # Vagas aceitas (exportado da Etapa 2)
    │       │   ├── CargosReferencia.csv             # 17 cargos de referência CBO / Novo CAGED
    │       │   ├── CargosVinculados.csv             # Vínculo vaga → cargo de referência
    │       │   ├── Cidades.csv                      # 25 localidades (23 cidades + 2 regiões)
    │       │   ├── c1_ranking.csv ... c5_ranking.csv  # Resultados das consultas C1 a C5
    │       │   └── k1_ranking.csv ... k4_ranking.csv  # Resultados das conferências K1 a K4
    │       ├── docs/
    │       │   ├── modelo_relacional.md             # Dicionário de dados, cardinalidades e regras
    │       │   └── diagrama_er.png                  # Diagrama Entidade-Relacionamento
    │       └── evidencias/
    │           └── estrutura.png                    # Tabelas, views e índices do banco
    │
    └── MA2026-entrega-final/                        # Diretório para a entrega final
        │
        ├── 01-vba/                                  # Etapa 4: Automação com macros VBA
        │
        ├── 02-bancodedados-sql/                     # Banco de dados da entrega final (artefatos atuais em 05-sql/)
        │
        ├── 03-api-web/                              # Etapa 6: Consumo de API REST
        │
        └── 04-powerbi-dashboard/                    # Etapa 7: Dashboard no Power BI
            ├── README.md                            # Documentação técnica da Etapa 7
            ├── VagaRadar_Dashboard.pbix             # Painel interativo do Power BI
            ├── VagaRadar_Dashboard.pdf              # Exportação do painel em PDF
            ├── dax/
            │   ├── medidas_finais.dax               # Todas as medidas do painel (tabela _Medidas)
            │   └── validacao.dax                    # Consultas DAX de batimento com o SQL
            ├── docs/
            │   ├── modelo_powerbi.md                # Tabelas, relacionamentos e correspondência entre etapas
            │   └── diagrama_modelo.png              # Diagrama do modelo no Power BI
            ├── evidencias/                          # Capturas das páginas e validação de resultados
            │   ├── p1_visao_executiva.png           # Página 1 -- Visão Executiva
            │   ├── p2_cargos_remuneracao.png        # Página 2 -- Cargos e Remuneração
            │   ├── p3_geografia_modalidade.png      # Página 3 -- Geografia e Modalidade
            │   ├── detalhe_cidade.png               # Página de detalhamento por cidade
            │   ├── dica_cidade.png                  # Dica de ferramenta por cidade
            │   ├── conferencia.png                  # Página oculta de conferência
            │   └── validacao_resultados.md          # Resultados das consultas de validação
            ├── m/                                   # Scripts em Código M
            │   ├── pConexaoODBC.pq                  # Parâmetro de conexão ODBC (dsn=Vagaradar)
            │   ├── tst_Conexao.pq                   # Diagnóstico da conexão e contagem das views
            │   ├── fato_vagas.pq                    # Importação da view fato_vagas
            │   ├── dim_cargo.pq                     # Importação da view dim_cargo
            │   ├── dim_cidade.pq                    # Importação da view dim_cidade
            │   └── dim_tempo.pq                     # Importação da view dim_tempo
            └── tema/
                └── tema_vagaradar.json              # Tema visual do relatório

```

## 🛠️ Tecnologias e Recursos Utilizados

* **Microsoft Excel** (Fórmulas avançadas, Power Query & Power Pivot)
* **Linguagem M** (Tratamento de dados, funções personalizadas e ETL)
* **Linguagem DAX** (Modelagem multidimensional, cálculos dinâmicos e auditoria)
* **VBA** (Automação de rotinas com macros)
* **SQLite / SQL** (Modelagem relacional, carga, views e consultas analíticas)
* **API REST** (Consumo e enriquecimento de dados externos)
* **Power BI Desktop** (Dashboard interativo conectado ao banco via ODBC)
* **Markdown (.md)** (Documentação técnica de repositório)

## 🚀 Resumo das Etapas do Projeto

### Etapa 1 -- Carga Inicial e Análise Exploratória (`01_excel/`)

* Organização da base inicial de vagas brutas e estrutura do cadastro de referência (`dados_brutos/`).
* Validação inicial das colunas essenciais (`ID_Vaga`, `Titulo_Vaga`, `Cidade`, `Data_Publicacao`, `salario_medio`).
* **Aba Bruto:** cópia fiel dos dois arquivos de origem (`jobs_dev` e `jobs_dados`), sem alterações.
* **Aba Tratado:** tabela `Tab_Vagas` com colunas calculadas por fórmulas: limpeza de textos, conversão de datas, localidade via `PROCX` no de-para (cidade, UF e região), cargo de referência, CBO, área e salário de referência, ano/mês/dia da semana, conferência do link com o `id`, detecção de IDs repetidos e possíveis duplicatas, e consolidação dos problemas encontrados em cada linha.
* **Aba Cadastros:** tabelas de apoio com os cargos de referência (CBO / Novo CAGED), o vínculo vaga → cargo e o de-para de localidades.
* **Aba Auditoria:** registro de cada inconsistência encontrada (campo, valor, tipo de problema, ação necessária e situação) e painel que confronta o total detectado com o total registrado.

### Etapa 2 -- ETL e Higienização de Dados (`02-powerquery/`)

* **Isolamento de Origem:** Utilização de parâmetros (`pPastaVagas` e `pArquivoCadastro`) para garantir a execução dinâmica em diferentes máquinas.
* **Leitura Combinada:** A consulta `Vagas_Bruto` lê todos os arquivos `.xlsx` da pasta de vagas, ignora arquivos temporários e preserva a origem de cada linha (`Arquivo_Origem` e `Linha_Origem`).
* **Padronização:** Aplicação de funções personalizadas M (`fnValorOficial`, `fnData`, `fnPadronizarColunas`) para remoção de acentos, acertos de caixa e datas.
* **Mapeamento de Cargos:** Relacionamento N:1 entre títulos de vagas e 17 cargos de referência (`CargoReferencia` e `CargosVinculados`).
* **Auditoria de Rejeições:** Separação de 161 linhas brutas descartadas com inconsistências na consulta `rejeitados.pq`, com os motivos agrupados em `Conf_Motivos`.
* **Resultado:** De **1.523 linhas lidas**, carga limpa com **1.362 vagas válidas** e **161 rejeitadas**, com diferença de reconciliação **zero** em `Conf_Reconciliacao`.

### Etapa 3 -- Modelagem Relacional e DAX (`03-powerpivot/`)

* **Modelo Star Schema:** Criação do modelo dimensional conectando `fVagas` com `CargoReferencia`, `Cidades` e `dCalendario` (ano de 2026, com feriados), com relacionamentos N:1 ativos e filtro em direção única.
* **Indicadores DAX:** Desenvolvimento de medidas para contagem de vagas (`[Vagas Postadas]`), salário médio (`[Salário Médio de TI]`), salário base nacional por cálculo reverso (`[Salario Medio Brasil]`) e vagas remotas (`[Qtd Vagas Remotas]`).
* **Reconciliação e Integridade:** Implementação de medidas de auditoria de integridade (`Conf Linhas...`, `Conf PK Duplicada...`, `Conf Vagas sem...`) vinculadas à aba **Conferência** através de funções `=VALORCUBO()`, garantindo diferença **zero**.
* **Validação:** Aba **Validação** com tabelas dinâmicas de salário médio, vagas postadas e vagas remotas por cidade e mês, e de vagas por dia da semana.

### Etapa 4 -- Automação VBA (`01-vba/`)

* Rotina de consulta à API com inclusão incremental de vagas novas, sem duplicação, e emissão de resumo semanal (macros `.bas`).
* Etapa em desenvolvimento.

### Etapa 5 -- Banco de Dados Relacional SQLite (`05-sql/`)

* **Modelagem (DDL):** Criação das tabelas `cidades` (25), `cargos_referencia` (17), `calendario` (365), `vagas` (1.362) e `cargos_vinculados` (1.362), com tabelas de staging (`stg_*`) e integridade referencial ativa (`PRAGMA foreign_keys = ON`), usando `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL` e `CHECK`.
* **Carga:** Importação dos CSVs exportados da Etapa 2 para as tabelas staging e conversão para o modelo tipado (`vagaradar_carga.sql`), com calendário gerado por CTE recursiva.
* **Views Estrela:** `dim_cidade`, `dim_cargo`, `dim_tempo` e `fato_vagas`, que servem de fonte para o Power BI.
* **Consultas Analíticas:**
  * **C1:** Ranking dos 10 cargos de referência mais demandados e salário médio vs. CAGED.
  * **C2:** Salário médio de TI por cidade e mês.
  * **C3:** Vagas postadas por cidade e mês.
  * **C4:** Vagas remotas por cidade e mês.
  * **C5:** Vagas postadas e salário médio por dia da semana.
* **Conferência:**
  * **K1:** Batimento entre a Etapa 2 (staging) e o banco SQLite.
  * **K2:** Integridade referencial nativa do SQLite (0 ocorrências).
  * **K3:** Testes de vagas sem cargo, sem cidade, sem data e PK duplicada (0 ocorrências).
  * **K4:** KPIs globais idênticos às medidas DAX da Etapa 3.

### Etapa 6 -- Consumo de API REST (`03-api-web/`)

* Conexão com a API pública de vagas, com tratamento de paginação e carga incremental para enriquecimento da base.
* Etapa em desenvolvimento.

### Etapa 7 -- Dashboard no Power BI (`04-powerbi-dashboard/`)

* **Conexão:** Importação das views do `vagaradar.db` via SQLite3 ODBC Driver (DSN `Vagaradar`, parâmetro `pConexaoODBC`), sem dados digitados manualmente.
* **Modelo:** Tabela fato `fato_vagas` ligada a `dim_cargo`, `dim_cidade` e `dim_tempo` (Tabela de Datas com hierarquia ano → trimestre → mês → data), com relacionamentos N:1 em direção única e tabela `_Medidas` organizada em pastas.
* **Páginas do Painel:**
  * **Visão Executiva:** KPIs principais, evolução mensal de vagas e salário, cidades com mais vagas e modelo de trabalho.
  * **Cargos e Remuneração:** 10 cargos CBO mais demandados, salário ofertado vs. CAGED e peso de cada área.
  * **Geografia e Modalidade:** distribuição do trabalho remoto entre municípios e volume e salário por cidade e mês.
  * **Detalhe por Cidade**, **dica de ferramenta** por cidade e página oculta de **Conferência**.
* **Medidas Finais:** KPIs da Etapa 3, comparativos com o Novo CAGED (`[Salário Médio CAGED]`, `[Diferença vs CAGED]`), participação e ranking de cargos (`[Participação %]`, `[Ranking Cargo]`), inteligência de tempo (`[Vagas Mês Anterior]`, `[Cresc. MoM %]`, `[Vagas Acumulado Ano]`), vagas por modalidade com cores padronizadas, rótulos dinâmicos e medidas de conferência.
* **Validação:** O arquivo `validacao.dax` reproduz no Power BI as consultas K4, C1, C4 e C5 do SQL, com os resultados registrados em `evidencias/validacao_resultados.md`.
* **Batimento:** Indicadores idênticos entre Etapa 3, Etapa 5 e Power BI (**1.362** vagas postadas, salário médio de TI de **R$ 10.273,79**, salário médio Brasil de **R$ 3.723,90**, **76** vagas remotas, **1.254** presenciais e **32** híbridas), com diferença **zero**.

## 📋 Como Executar o Projeto

1. Clone ou faça o download deste repositório para o seu computador.
2. **Etapa 2 (Power Query):** Abra o arquivo `02-powerquery/Vagaradar_02_PowerQuery.xlsx` no Microsoft Excel.
   * Vá em **Dados** $\rightarrow$ **Obter Dados** $\rightarrow$ **Iniciar Editor do Power Query** $\rightarrow$ **Gerenciar Parâmetros**.
   * Altere `pPastaVagas` para o caminho local da pasta `dados_brutos/vagas/` e `pArquivoCadastro` para o caminho do arquivo `dados_brutos/Cadastro.xlsx`.
   * Clique em **Fechar e Carregar** e execute **Dados** $\rightarrow$ **Atualizar Tudo**.
3. **Etapa 3 (Power Pivot):** Abra o arquivo `03-powerpivot/VagaRadar_03_PowerPivot.xlsx` no Microsoft Excel.
   * Vá em **Dados** $\rightarrow$ **Obter Dados** $\rightarrow$ **Iniciar Editor do Power Query**.
   * Na guia **Página Inicial**, clique em **Gerenciar Parâmetros**.
   * Altere o valor do parâmetro `pArquivoEtapa2` apontando para o caminho local do arquivo `Vagaradar_02_PowerQuery.xlsx` na sua pasta `02-powerquery/`.
   * Clique em **Fechar e Carregar** e execute **Dados** $\rightarrow$ **Atualizar Tudo**.
   * Confira a aba **Conferência**: todas as diferenças devem ser zero.
4. **Etapa 5 (SQL):** O arquivo `05-sql/vagaradar.db` já está populado. Para recriá-lo, execute os scripts na ordem:
   * `vagaradar_ddl.sql` $\rightarrow$ importar os CSVs da pasta `csv/` nas tabelas `stg_*` $\rightarrow$ `vagaradar_carga.sql` $\rightarrow$ `vagaradar_views.sql` $\rightarrow$ `vagaradar_conferencia.sql`.
   * As consultas analíticas estão em `vagaradar_consultas.sql`.
5. **Etapa 7 (Power BI):**
   * Instale o **SQLite3 ODBC Driver (64 bits)** e crie um DSN de usuário chamado `Vagaradar` apontando para o arquivo `05-sql/vagaradar.db`.
   * Abra o arquivo `04-powerbi-dashboard/VagaRadar_Dashboard.pbix` no Power BI Desktop e clique em **Atualizar**.
   * Se usar outro nome de DSN, altere o parâmetro `pConexaoODBC`.
