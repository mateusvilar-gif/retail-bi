# Retail Analytics | BI II
**Autor:** Mateus Vilar.
Projeto acadêmico de análise de receita, pedidos, produtos, clientes e mercados. Fonte real: https://archive.ics.uci.edu/dataset/352/online+retail. Documentação em docs/; códigos Power Query e DAX em codigos/; slides em apresentacao/.

## Como executar
1. Confirmar aprovação do dataset com professor e que não foi usado em aula.
2. Extrair ZIP completo para uma pasta local. Executar `powershell -NoProfile -ExecutionPolicy Bypass -File .\baixar_dados.ps1` a partir da pasta (ou baixar manualmente e editar parâmetro CaminhoArquivo em model.bim com editor de texto).
3. Abrir pbip/Retail.pbip no Power BI Desktop atualizado. O projeto é um protótipo gerado sem validação no Desktop; se falhar, criar projeto em branco, salvar como PBIP, inserir consultas M na ordem Base, dimensões, fato, Medidas, configurar relações, medidas e RLS conforme docs. Para Base, criar antes parâmetro de texto CaminhoArquivo com caminho da planilha. Desativar carga de Base.
4. Atualizar; marcar DimCalendario como tabela de datas. Conferir visuais e corrigir eventuais incompatibilidades PBIR. Aplicar tema em Exibição > Temas > Procurar temas. Filtrar meses completos para comparações, especialmente dezembro/2011.
5. Validar os valores e capturar evidências RLS; completar resultados e slides com dados reais. Não publicar arquivo com resultados não validados.
6. Criar repositório público e fazer commits reais conforme etapas concluídas: documentação, modelo/ETL, DAX/RLS, dashboard e evidências, apresentação. Não fabricar histórico. Abrir PBIP novamente a partir de clone limpo e atualizar caminho.

Prazo: 07/12/2026 23h59; apresentação 08/12/2026, 15 min. IA usada como apoio; autor precisa compreender e validar cada etapa.

## Atualização automática de resultados
No Windows com Python 3 instalado e internet, execute `FINALIZAR_DADOS.cmd`. Ele baixa os dados oficiais, ajusta o caminho do modelo, instala as dependências Python e calcula os KPIs segundo as regras de Base.m. Gera docs/resultados.json (total, meses e trimestre de referência dos OKRs) e atualiza o último slide em apresentacao/slides.pdf. Compare os valores com o Power BI; o processamento independente não substitui a validação. O download não foi possível no ambiente de preparação, portanto os valores reais não estão preenchidos ainda.

Projeto individual informado pelo autor; confirmar autorização do professor, pois o enunciado prevê duplas.

## Preparação adicional — 07/12/2026
Comece por `LEIA_PRIMEIRO.md`. O pacote inclui Git local com commits reais da assistência técnica, seis KPIs na visão executiva, 19 medidas, quatro relações explícitas, dois papéis e três páginas com seletores de período e mercado. A revisão estática verifica arquivos e referências; não substitui a execução do Power BI. A automação local gera resultados, linha de base dos OKRs e PDF após o download da base oficial. Não foram preenchidos números fictícios ou capturas simuladas. O histórico identifica os commits de assistência técnica como tais. O autor deve validar e compreender o trabalho antes de entregar.
