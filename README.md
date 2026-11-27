# VagaRadar -- Análise e BI de Vagas de Emprego em Tecnologia

O **VagaRadar** é um projeto completo de Business Intelligence desenvolvido para a disciplina de Microinformática Aplicada (FATEC São Paulo). O objetivo do projeto é estruturar, higienizar e analisar dados de vagas de emprego na área de TI, transformando registros brutos em um modelo relacional robusto para análises salariais, distribuição geográfica e tendências de recrutamento.

## 📂 Estrutura do Repositório

O repositório está organizado segundo o padrão acadêmico exigido para as entregas parciais e finais da disciplina:

```
.
├── README.md                                    # Documentação principal do repositório
└── MA2026-projeto-pratico/
    ├── MA2026-entrega-parcial/                  # Diretório com a entrega parcial do projeto
    │   ├── dados_brutos/                        # Arquivos brutos originais
    │   │   ├── vagas/                           # Arquivos fonte de vagas de emprego
    │   │   └── Cadastro.xlsx                    # Planilha de apoio e cadastros de referência
    │   │
    │   ├── 01-excel/                            # Etapa 1: Carga inicial e análises preliminares
    │   │   └── VagaRadar_01_Excel.xlsx          # Planilha com dados brutos organizados
    │   │
    │   ├── 02-powerquery/                       # Etapa 2: ETL e Tratamento no Power Query
    │   │   ├── README.md                        # Documentação técnica e regras da Etapa 2
    │   │   ├── Vagaradar_02_PowerQuery.xlsx     # Planilha contendo o processo de ETL em M
    │   │   ├── dados_limpos/                    # Dados higienizados exportados
    │   │   ├── evidencias/                      # Evidências de conferência e reconciliação
    │   │   └── scripts_m/                       # Scripts em Código M (.pq)
    │   │
    │   └── 03-powerpivot/                       # Etapa 3: Modelagem Relacional e DAX
    │       ├── README.md                        # Documentação técnica e instruções da Etapa 3
    │       ├── VagaRadar_03_PowerPivot.xlsx     # Modelo de Dados relacional e Tabelas Dinâmicas
    │       ├── dax/                             # Backup das fórmulas DAX
    │       ├── docs/                            # Documentação formal do modelo relacional
    │       ├── evidencias/                      # Capturas de tela de evidências
    │       └── scripts_m/                       # Scripts em Código M da Etapa 3
    │
    └── MA2026-entrega-final/                    # Diretório para a entrega final
        ├── 02-bancodedados-sql/                 # Etapa 4: Banco de Dados Relacional SQLite
        │   ├── README.MD                        # Documentação técnica da Etapa 4
        │   ├── vagaradar.db                     # Banco SQLite populado e validado
        │   ├── vagaradar_ddl.sql                # Criação das tabelas, índices e tabelas staging
        │   ├── vagaradar_carga.sql              # Carga limpa e tipada (staging → modelo)
        │   ├── vagaradar_views.sql              # Views estrela (dim_cidade, dim_cargo, dim_tempo, fato_vagas)
        │   ├── vagaradar_consultas.sql          # Consultas analíticas C1 a C5
        │   ├── vagaradar_conferencia.sql        # Consultas de auditoria e reconciliação K1 a K4
        │   ├── vagaradar_diagnostico.sql        # Consultas auxiliares de auditoria pré-carga
        │   ├── csv/                             # CSVs de entrada e resultados das consultas
        │   ├── docs/                            # Modelo relacional e diagrama ER
        │   └── evidencias/                      # Capturas de tela de evidências
        │
        └── 04-powerbi-dashboard/                # Etapa 5: Dashboard no Power BI
            ├── README.md                        # Documentação técnica da Etapa 5
            ├── VagaRadar_Dashboard.pbix         # Painel interativo do Power BI
            ├── VagaRadar_Dashboard.pdf          # Exportação do painel em PDF
            ├── dax/                             # Medidas finais e consultas de validação DAX
            ├── docs/                            # Documentação do modelo do Power BI
            ├── evidencias/                      # Capturas das páginas e validação de resultados
            ├── m/                               # Scripts em Código M (conexão ODBC e views)
            └── tema/                            # Tema visual do relatório (.json)

```

## 🛠️ Tecnologias e Recursos Utilizados

* **Microsoft Excel** (Power Query & Power Pivot)
* **Linguagem M** (Tratamento de dados, funções personalizadas e ETL)
* **Linguagem DAX** (Modelagem multidimensional, cálculos dinâmicos e auditoria)
* **SQLite / SQL** (Modelagem relacional, carga, views e consultas analíticas)
* **Power BI Desktop** (Dashboard interativo conectado ao banco via ODBC)
* **Markdown (.md)** (Documentação técnica de repositório)

## 🚀 Resumo das Etapas do Projeto

### Etapa 1 -- Carga Inicial e Análise Exploratória (`01-excel/`)

* Organização da base inicial de vagas brutas e estrutura do cadastro de referência (`dados_brutos/`).
* Validação inicial das colunas essenciais (`ID_Vaga`, `Titulo_Vaga`, `Cidade`, `Data_Publicacao`, `salario_medio`).

### Etapa 2 -- ETL e Higienização de Dados (`02-powerquery/`)

* **Isolamento de Origem:** Utilização de parâmetros (`pPastaVagas` e `pArquivoCadastro`) para garantir a execução dinâmica em diferentes máquinas.
* **Padronização:** Aplicação de funções personalizadas M (`fnValorOficial`, `fnData`, `fnPadronizarColunas`) para remoção de acentos, acertos de caixa e datas.
* **Mapeamento de Cargos:** Relacionamento N:1 entre títulos de vagas e 17 cargos de referência (`CargoReferencia` e `CargosVinculados`).
* **Auditoria de Rejeições:** Separação de 161 linhas brutas descartadas com inconsistências na consulta `rejeitados.pq`.
* **Resultado:** De **1.523 linhas lidas**, carga limpa com **1.362 vagas válidas** e **161 rejeitadas** (diferença de reconciliação **zero** em `Conf_Reconciliacao`).

### Etapa 3 -- Modelagem Relacional e DAX (`03-powerpivot/`)

* **Modelo Star Schema:** Criação do modelo dimensional conectando `fVagas` com `CargoReferencia`, `Cidades` e `dCalendario` (ano de 2026).
* **Indicadores DAX:** Desenvolvimento de medidas para contagem de vagas (`[Vagas Postadas]`), salário médio (`[Salário Médio de TI]`), salário base nacional por cálculo reverso (`[Salario Medio Brasil]`) e vagas remotas (`[Qtd Vagas Remotas]`).
* **Reconciliação e Integridade:** Implementação de medidas de auditoria de integridade (`Conf Linhas...`, `Conf PK Duplicada...`, `Conf Vagas sem...`) vinculadas à aba **Conferência** através de funções `=VALORCUBO()`, garantindo diferença **zero**.

### Etapa 4 -- Banco de Dados Relacional SQLite (`02-bancodedados-sql/`)

* **Modelagem (DDL):** Criação das tabelas `cidades` (25), `cargos_referencia` (17), `calendario` (365), `vagas` (1.362) e `cargos_vinculados` (1.362), com tabelas de staging (`stg_*`) e integridade referencial ativa (`PRAGMA foreign_keys = ON`).
* **Carga:** Importação dos CSVs exportados da Etapa 2 para as tabelas staging e conversão para o modelo tipado (`vagaradar_carga.sql`), com calendário gerado por CTE recursiva.
* **Views Estrela:** `dim_cidade`, `dim_cargo`, `dim_tempo` e `fato_vagas`, que servem de fonte para o Power BI.
* **Consultas Analíticas (C1 a C5):** Ranking dos 10 cargos mais demandados vs. CAGED, salário médio e vagas por cidade e mês, vagas remotas por cidade e mês e vagas por dia da semana.
* **Conferência (K1 a K4):** Batimento com a Etapa 2, testes de integridade (órfãs e PK duplicada) e KPIs globais idênticos às medidas DAX da Etapa 3.

### Etapa 5 -- Dashboard no Power BI (`04-powerbi-dashboard/`)

* **Conexão:** Importação das views do `vagaradar.db` via SQLite3 ODBC Driver (DSN `Vagaradar`, parâmetro `pConexaoODBC`), sem dados digitados manualmente.
* **Modelo:** Tabela fato `fato_vagas` ligada a `dim_cargo`, `dim_cidade` e `dim_tempo` (Tabela de Datas), com relacionamentos N:1 em direção única e tabela `_Medidas` organizada em pastas.
* **Painel:** Três páginas principais (Visão Executiva, Cargos e Remuneração, Geografia e Modalidade), além de detalhamento por cidade, dica de ferramenta e página oculta de conferência.
* **Medidas Finais:** KPIs da Etapa 3, comparativos com o Novo CAGED, participação e ranking de cargos, inteligência de tempo (`[Cresc. MoM %]`, `[Vagas Acumulado Ano]`) e medidas de conferência.
* **Batimento:** Indicadores idênticos entre Etapa 3, Etapa 4 e Power BI (1.362 vagas, salário médio de TI de R$ 10.273,79 e 76 vagas remotas), com diferença **zero**.

## 📋 Como Executar o Projeto

1. Clone ou faça o download deste repositório para o seu computador.
2. Abra o arquivo `03-powerpivot/VagaRadar_03_PowerPivot.xlsx` no Microsoft Excel.
3. Para parametrizar o caminho na sua máquina:
   * Vá em **Dados** $\rightarrow$ **Obter Dados** $\rightarrow$ **Iniciar Editor do Power Query**.
   * Na guia **Página Inicial**, clique em **Gerenciar Parâmetros**.
   * Altere o valor do parâmetro `pArquivoEtapa2` apontando para o caminho local do arquivo `Vagaradar_02_PowerQuery.xlsx` na sua pasta `02-powerquery/`.
   * Clique em **Fechar e Carregar** e execute **Dados** $\rightarrow$ **Atualizar Tudo**.
4. Para recriar o banco de dados (o arquivo `vagaradar.db` já está populado), execute os scripts da pasta `02-bancodedados-sql/` na ordem:
   * `vagaradar_ddl.sql` $\rightarrow$ importar os CSVs da pasta `csv/` nas tabelas `stg_*` $\rightarrow$ `vagaradar_carga.sql` $\rightarrow$ `vagaradar_views.sql` $\rightarrow$ `vagaradar_conferencia.sql`.
5. Para abrir o dashboard:
   * Instale o **SQLite3 ODBC Driver (64 bits)** e crie um DSN de usuário chamado `Vagaradar` apontando para o arquivo `vagaradar.db`.
   * Abra o arquivo `04-powerbi-dashboard/VagaRadar_Dashboard.pbix` no Power BI Desktop e clique em **Atualizar**.
