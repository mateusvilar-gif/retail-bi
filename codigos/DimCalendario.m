let
 Inicio = #date(2010,1,1), Fim = #date(2011,12,31),
 Datas = Table.FromList(List.Dates(Inicio,Duration.Days(Fim-Inicio)+1,#duration(1,0,0,0)),Splitter.SplitByNothing(),{"data"}),
 Tipo = Table.TransformColumnTypes(Datas,{{"data",type date}}),
 Ano = Table.AddColumn(Tipo,"ano",each Date.Year([data]),Int64.Type),
 Mes = Table.AddColumn(Ano,"mes_num",each Date.Month([data]),Int64.Type),
 Nome = Table.AddColumn(Mes,"mes",each Date.ToText([data],"MMM","pt-BR"),type text),
 AnoMes = Table.AddColumn(Nome,"ano_mes",each Date.ToText([data],"yyyy-MM"),type text),
 Trimestre = Table.AddColumn(AnoMes,"trimestre",each Date.QuarterOfYear([data]),Int64.Type),
 Dia = Table.AddColumn(Trimestre,"dia",each Date.Day([data]),Int64.Type),
 Resultado = Table.AddColumn(Dia,"dia_semana",each Date.DayOfWeekName([data],"pt-BR"),type text)
in Resultado