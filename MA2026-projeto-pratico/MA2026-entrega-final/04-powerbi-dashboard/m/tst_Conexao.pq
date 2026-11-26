// tst_Conexao — diagnóstico da conexão ODBC (desmarcar "Habilitar carga" no Power Query)
// Mostra a versão do SQLite e a contagem de linhas de cada view da camada estrela.
let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT sqlite_version() AS versao,
                (SELECT COUNT(*) FROM dim_cargo)  AS dim_cargo,
                (SELECT COUNT(*) FROM dim_cidade) AS dim_cidade,
                (SELECT COUNT(*) FROM dim_tempo)  AS dim_tempo,
                (SELECT COUNT(*) FROM fato_vagas) AS fato_vagas")
in
    Fonte
