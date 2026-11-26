// dim_cargo — view dim_cargo da Etapa IV (= CargosReferencia da Etapa III)
// Grão: 1 cargo de referência CBO / Novo CAGED (17 linhas)
let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT id_cargo, cargo_referencia, cbo, area, salario_p25, salario_medio_caged,
                salario_p75, salario_teto, fonte, data_referencia,
                indice_medio_vs_brasil, indice_p25_vs_brasil
         FROM dim_cargo"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"id_cargo", Int64.Type},
        {"cargo_referencia", type text},
        {"cbo", type text},
        {"area", type text},
        {"salario_p25", Currency.Type},
        {"salario_medio_caged", Currency.Type},
        {"salario_p75", Currency.Type},
        {"salario_teto", Currency.Type},
        {"fonte", type text},
        {"data_referencia", type date},
        {"indice_medio_vs_brasil", type number},
        {"indice_p25_vs_brasil", type number}
    }, "en-US")
in
    Tipos
