-- C1) Ranking dos 10 cargos de referência mais demandados e salário médio vs. CAGED
SELECT
    cr.id_cargo,
    cr.cargo_referencia,
    cr.cbo,
    cr.area,
    COUNT(v.id_vaga) AS qtd_vagas,
    ROUND(AVG(v.salario_medio), 2) AS salario_medio_ofertado,
    cr.salario_medio AS salario_medio_caged
FROM vagas v
JOIN cargos_vinculados cv ON cv.id_vaga = v.id_vaga
JOIN cargos_referencia cr ON cr.id_cargo = cv.id_cargo
GROUP BY cr.id_cargo, cr.cargo_referencia, cr.cbo, cr.area, cr.salario_medio
ORDER BY qtd_vagas DESC, cr.id_cargo
LIMIT 10;

-- C2) Salário Médio de TI por Cidade e Mês (espelha Tabela 1 da aba Validacao)
SELECT
    c.cidade,
    cal.mes,
    cal.mes_abrev,
    ROUND(AVG(v.salario_medio), 2) AS salario_medio_ti
FROM vagas v
JOIN cidades c ON c.cidade = v.cidade
JOIN calendario cal ON cal.data = v.data_publicacao
GROUP BY c.cidade, cal.mes, cal.mes_abrev
ORDER BY c.cidade, cal.mes;

-- C3) Vagas Postadas por Cidade e Mês (espelha Tabela 2 da aba Validacao)
SELECT
    c.cidade,
    cal.mes,
    cal.mes_abrev,
    COUNT(v.id_vaga) AS vagas_postadas
FROM vagas v
JOIN cidades c ON c.cidade = v.cidade
JOIN calendario cal ON cal.data = v.data_publicacao
GROUP BY c.cidade, cal.mes, cal.mes_abrev
ORDER BY c.cidade, cal.mes;

-- C4) Quantidade de Vagas Remotas por Cidade e Mês (espelha Tabela 3 da aba Validacao)
SELECT
    c.cidade,
    cal.mes,
    cal.mes_abrev,
    COUNT(v.id_vaga) AS qtd_vagas_remotas
FROM vagas v
JOIN cidades c ON c.cidade = v.cidade
JOIN calendario cal ON cal.data = v.data_publicacao
WHERE v.modelo_trabalho = 'Remote'
GROUP BY c.cidade, cal.mes, cal.mes_abrev
ORDER BY c.cidade, cal.mes;

-- C5) Vagas Postadas e Salário Médio por Dia da Semana (espelha Tabela 4 da aba Validacao)
SELECT
    cal.dia_semana,
    cal.nome_dia,
    COUNT(v.id_vaga) AS vagas_postadas,
    ROUND(AVG(v.salario_medio), 2) AS salario_medio_ti
FROM vagas v
JOIN calendario cal ON cal.data = v.data_publicacao
GROUP BY cal.dia_semana, cal.nome_dia
ORDER BY cal.dia_semana;