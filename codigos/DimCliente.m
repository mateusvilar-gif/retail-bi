let
 Resultado = Table.Distinct(Table.SelectColumns(Base,{"cliente_id"}))
in Resultado