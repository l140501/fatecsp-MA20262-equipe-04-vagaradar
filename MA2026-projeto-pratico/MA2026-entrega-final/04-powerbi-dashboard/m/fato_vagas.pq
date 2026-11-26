// fato_vagas — view fato_vagas da Etapa IV (= fVagas + CargosVinculados da Etapa III)
// Grão: 1 vaga de TI aceita (1.362 linhas). CAST explícito evita [Binary] no driver SQLite ODBC.
let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT CAST(id_vaga AS TEXT) AS id_vaga,
                titulo_vaga, area, empresa, modelo_trabalho,
                cidade, uf, data, dia_semana_publicacao, id_cargo, cargo_raw,
                salario_medio, indice_medio_vs_brasil_ajustado,
                CAST(salario_brasil_estimado AS REAL) AS salario_brasil_estimado,
                CAST(flag_remoto AS INTEGER) AS flag_remoto
         FROM fato_vagas"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"id_vaga", Int64.Type}, {"titulo_vaga", type text}, {"area", type text},
        {"empresa", type text}, {"modelo_trabalho", type text}, {"cidade", type text},
        {"uf", type text}, {"data", type date}, {"dia_semana_publicacao", type text},
        {"id_cargo", Int64.Type}, {"cargo_raw", type text}, {"salario_medio", Currency.Type},
        {"indice_medio_vs_brasil_ajustado", type number},
        {"salario_brasil_estimado", Currency.Type}, {"flag_remoto", Int64.Type}
    }, "en-US")
in
    Tipos