let
 Fonte = Table.Distinct(Table.SelectColumns(Base,{"pais"})),
 Resultado = Table.AddColumn(Fonte,"mercado", each if [pais] = "United Kingdom" then "Reino Unido" else "Internacional", type text)
in Resultado