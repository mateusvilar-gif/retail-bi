# Roteiro — 15 minutos
0–2 min: contexto e problema. 2–4 min: KPIs e OKRs. 4–6 min: modelo e ETL. 6–12 min: abrir PBIP, mostrar três páginas, selecionar um mês completo e comparar mercados/produtos. 12–14 min: demonstrar os dois papéis. 14–15 min: conclusões verificadas e próximos passos. Ensaiar e preencher números reais após atualização.

Perguntas prováveis: por que fato por item? Porque uma fatura pode conter vários produtos. Por que calendário separado? Permite time intelligence e filtros consistentes. Por que DISTINCTCOUNT? Evita contar itens como pedidos. Por que receita líquida não é lucro? Não há custos. Por que preservar cliente desconhecido? Evita perder receita. Como RLS funciona? Filtro na dimensão propaga para a fato. Como tratar dezembro de 2011? Mês parcial, não comparar diretamente com mês completo.

## Fala sugerida para a defesa
1. “Nosso desafio é entender o desempenho de um varejista virtual britânico e identificar oportunidades de receita e redução de cancelamentos.”
2. “Usamos seis KPIs ligados a dois objetivos: crescimento eficiente e diversificação com redução de perdas. As metas são propostas sobre o trimestre de julho a setembro de 2011, não resultados atingidos.”
3. “O grão é o item de fatura. As dimensões de produto, cliente, país e calendário filtram a fato; o tratamento ocorre no Power Query. Preservamos clientes sem identificação para não perder receita.”
4. “Na visão executiva, mostro os seis indicadores e a série mensal. Na página de produtos, mostro quais itens concentram receita; em mercados, comparo países e cancelamentos. Dezembro de 2011 não é um mês completo.”
5. “O RLS separa o mercado britânico dos demais mercados. Vou demonstrar a troca de papel e como os países disponíveis mudam.”
6. “Com os resultados validados, recomendo priorizar os itens e mercados relevantes e acompanhar a taxa de cancelamento. Receita líquida aqui não é lucro, pois não temos custos.”

Consulte `docs/resultados.md` após executar o instalador para substituir observações genéricas por números verificados. Use o código do produto quando ele identificar o ranking com mais precisão que a descrição. Não alegue causalidade nem resultados futuros.
