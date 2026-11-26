# Etapa 5 — Banco de Dados Relacional SQLite (`VagaRadar`)

Modelagem relacional, carga ETL, views analíticas (modelo estrela) e validação de integridade da base **VagaRadar** em **SQLite 3**, preservando 100% de reconciliação com as etapas anteriores de Power Query (Etapa 2) e Power Pivot / DAX (Etapa 3).

---

## Estrutura da Pasta `05-sql/`

```text
05-sql/
├── csv/
│   ├── fVagas.csv                  # 1.362 vagas aceitas (exportado da Etapa 2)
│   ├── CargosReferencia.csv        # 17 cargos de referência CBO / Novo CAGED
│   ├── CargosVinculados.csv        # Vínculo vaga ↔ cargo de referência
│   └── Cidades.csv                 # 25 localidades normalizadas (23 cidades + 2 regiões)
├── docs/
│   ├── modelo_relacional.md        # Dicionário de dados, cardinalidades e regras de negócio
│   └── diagrama_er.png             # Diagrama Entidade-Relacionamento gerado no DBeaver
├── evidencias/
│   ├── estrutura.png               # Estrutura de tabelas, views e índices no banco
│   ├── plano_c4.png                # Plano de execução (EXPLAIN QUERY PLAN) da consulta C4
│   ├── c1_ranking_cargos.csv       # Resultado C1: Top 10 cargos mais demandados
│   ├── c2_salario_cidade_mes.csv   # Resultado C2: Salário médio de TI por cidade e mês
│   ├── c3_vagas_cidade_mes.csv     # Resultado C3: Vagas postadas por cidade e mês
│   ├── c4_remotas_cidade_mes.csv   # Resultado C4: Vagas remotas por cidade e mês
│   ├── c5_vagas_dia_semana.csv     # Resultado C5: Vagas e salário por dia da semana
│   ├── k1_batimento.csv            # Resultado K1: Batimento Staging × Banco SQLite
│   ├── k3_integridade.csv          # Resultado K3: Testes de órfãs e duplicidade de PK
│   └── k4_kpis.csv                 # Resultado K4: KPIs globais (DAX Etapa 3 × SQLite)
├── vagaradar.db                    # Banco SQLite populado e validado
├── vagaradar_ddl.sql               # Criação das 5 tabelas, 5 índices e 4 tabelas staging
├── vagaradar_carga.sql             # Carga limpa e tipada (CTE recursiva + staging → modelo)
├── vagaradar_views.sql             # Views estrela (dim_cidade, dim_cargo, dim_tempo, fato_vagas)
├── vagaradar_consultas.sql         # Consultas analíticas C1 a C5
├── vagaradar_conferencia.sql       # Consultas de auditoria e reconciliação K1 a K4
└── vagaradar_diagnostico.sql       # Consultas auxiliares de auditoria pré-carga (staging)