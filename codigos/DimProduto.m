let
 Fonte = Table.SelectColumns(Base,{"produto_id","descricao"}),
 Resultado = Table.Group(Fonte,{"produto_id"},{{"descricao", each List.First(List.Sort(List.Distinct([descricao]))), type text}})
in Resultado