// dim_cidade — view dim_cidade da Etapa IV (= Cidades da Etapa III)
// Grão: 1 cidade ou macrorregião de SP (25 linhas)
let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT cidade, uf, local_origem, precisao, chave_local
         FROM dim_cidade"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"cidade", type text},
        {"uf", type text},
        {"local_origem", type text},
        {"precisao", type text},
        {"chave_local", type text}
    }, "en-US")
in
    Tipos
