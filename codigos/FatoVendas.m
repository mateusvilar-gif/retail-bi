let
 Fonte = Base,
 Resultado = Table.SelectColumns(Fonte,{"pedido","produto_id","cliente_id","pais","data","quantidade","preco_unitario","status","valor"})
in Resultado