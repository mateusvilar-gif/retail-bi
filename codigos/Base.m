let
    Fonte = Excel.Workbook(File.Contents(CaminhoArquivo), null, true),
    Planilha = Fonte{[Item="Online Retail",Kind="Sheet"]}[Data],
    Cabecalho = Table.PromoteHeaders(Planilha, [PromoteAllScalars=true]),
    Renomeado = Table.RenameColumns(Cabecalho, {{"InvoiceNo","pedido"},{"StockCode","produto_id"},{"Description","descricao"},{"Quantity","quantidade"},{"InvoiceDate","data_hora"},{"UnitPrice","preco_unitario"},{"CustomerID","cliente_id"},{"Country","pais"}}),
    Tipos = Table.TransformColumnTypes(Renomeado, {{"pedido",type text},{"produto_id",type text},{"descricao",type text},{"quantidade",Int64.Type},{"data_hora",type datetime},{"preco_unitario",Currency.Type},{"cliente_id",type text},{"pais",type text}}, "en-GB"),
    Textos = Table.TransformColumns(Tipos, {{"pedido", each if _ = null then null else Text.Trim(_), type text},{"produto_id", each if _ = null then null else Text.Upper(Text.Trim(_)), type text},{"descricao", each if _ = null or Text.Trim(_) = "" then "Sem descricao" else Text.Trim(_), type text},{"cliente_id", each if _ = null or Text.Trim(_) = "" then "DESCONHECIDO" else Text.Trim(_), type text},{"pais", each if _ = null or Text.Trim(_) = "" then "Desconhecido" else Text.Trim(_), type text}}),
    Validos = Table.SelectRows(Textos, each [pedido] <> null and [pedido] <> "" and [produto_id] <> null and [produto_id] <> "" and [data_hora] <> null and [quantidade] <> null and [preco_unitario] <> null and [preco_unitario] > 0 and [quantidade] <> 0),
    SemDuplicatas = Table.Distinct(Validos),
    Data = Table.AddColumn(SemDuplicatas,"data", each Date.From([data_hora]), type date),
    Status = Table.AddColumn(Data,"status", each if Text.StartsWith(Text.Upper([pedido]),"C") or [quantidade] < 0 then "Cancelamento" else "Venda", type text),
    Valor = Table.AddColumn(Status,"valor", each Number.Abs([quantidade])*[preco_unitario], Currency.Type)
in Valor