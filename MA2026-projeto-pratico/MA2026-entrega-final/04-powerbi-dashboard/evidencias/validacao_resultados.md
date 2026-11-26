# Resultados das Consultas de Validação (`dax/validacao.dax`)

Execução realizada na **Exibição de Consulta DAX** do Power BI Desktop sobre `VagaRadar_Dashboard.pbix` e comparada com os arquivos `MA2026-entrega-parcial/05-sql/evidencias/k1_ranking.csv`..`k4_ranking.csv` e `c1_ranking.csv`..`c5_ranking.csv`.

## V-K4 — KPIs Globais

| vagas_postadas | salario_medio_ti | salario_medio_brasil | qtd_vagas_remotas |
|---:|---:|---:|---:|
| 1362 | 10273.79 | 3723.90 | 76 |

## V-C1 — Top 10 Cargos de Referência

| id_cargo | cargo_referencia | cbo | area | qtd_vagas | salario_medio_ofertado | salario_medio_caged |
|---:|---|---|---|---:|---:|---:|
| 2 | Engenheiro de Aplicativos em Computação | 2122-05 | Engenharia de Software | 394 | 13647.70 | 13683.00 |
| 1 | Analista de Desenvolvimento de Sistemas | 2124-05 | Desenvolvimento | 352 | 8498.00 | 8498.00 |
| 15 | Analista de Negócios | 1423-30 | Negócios / Produto | 326 | 7085.40 | 7041.00 |
| 12 | Administrador de Banco de Dados | 2123-05 | Banco de Dados | 171 | 9484.68 | 9435.00 |
| 17 | Gerente de Desenvolvimento de Sistemas | 1425-10 | Gestão | 49 | 19966.10 | 20097.00 |
| 14 | Analista de Sistemas de Automação | 2124-15 | Automação | 22 | 6221.00 | 6221.00 |
| 10 | Engenheiros de Sistemas Operacionais em Computação | 2122-15 | Infraestrutura / DevOps | 18 | 12528.00 | 12528.00 |
| 13 | Arquiteto de Soluções de Tecnologia da Informação | 2124-25 | Arquitetura | 17 | 14873.00 | 14873.00 |
| 3 | Programador de Sistemas de Informação | 3171-10 | Desenvolvimento | 5 | 6401.00 | 6401.00 |
| 11 | Administrador em Segurança da Informação | 2123-20 | Segurança | 5 | 9017.00 | 9017.00 |

## V-C4 — Vagas Remotas por Cidade e Mês

| cidade | mes | mes_abrev | qtd_vagas_remotas |
|---|---:|---|---:|
| Guarulhos | 10 | Out | 6 |
| Não informada (Grande SP) | 10 | Out | 1 |
| São Paulo | 7 | Jul | 2 |
| São Paulo | 9 | Set | 6 |
| São Paulo | 10 | Out | 61 |

## V-C5 — Vagas e Salário Médio por Dia da Semana

| dia_semana | nome_dia | vagas_postadas | salario_medio_ti |
|---:|---|---:|---:|
| 1 | segunda-feira | 142 | 10329.15 |
| 2 | terça-feira | 266 | 10342.65 |
| 3 | quarta-feira | 278 | 10089.31 |
| 4 | quinta-feira | 271 | 10361.63 |
| 5 | sexta-feira | 254 | 10091.71 |
| 6 | sábado | 117 | 10282.26 |
| 7 | domingo | 34 | 11643.38 |

## V-CONF — Integridade do Modelo

| linhas_fato_vagas | vagas_sem_cargo | vagas_sem_classif_cbo | vagas_sem_cidade | vagas_sem_data | pk_duplicada | dif_salario_brasil | dif_remotas |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1362 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
