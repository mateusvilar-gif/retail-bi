# Mateus — finalizar e entregar

O roteiro do professor exige entrega por **link do repositório público GitHub**, não por ZIP. Prazo: 07/12/2026, 23h59. Apresentação: 08/12/2026.

## 1. Preparar o Power BI (Windows)
Extraia toda a pasta RetailBI. Instale Power BI Desktop atualizado e Python 3 se ainda não tiver. Feche o Power BI e execute `FINALIZAR_DADOS.cmd`. O script baixa a base oficial (ou reaproveita a planilha em data), corrige o caminho, calcula os KPIs, gera `docs/resultados.md` e `docs/resultados.json`, atualiza `apresentacao/slides.pdf` e abre o PBIP. Se a rede falhar, baixe o ZIP da UCI pelo navegador e extraia `Online Retail.xlsx` na pasta `data`.

## 2. Conferir no Desktop — indispensável
- Clique Atualizar. Se necessário, habilite o formato PBIR em Arquivo > Opções e configurações > Opções > Recursos de visualização; use a versão atual do Desktop.
- Confira as quatro relações 1:N da dimensão para fato, com filtro único; marque DimCalendario como tabela de datas, usando `data`. Compare as seis medidas da página executiva com `docs/resultados.md`, sem filtros. Confira `Linhas` com `linhas_tratadas` em `resultados.json`.
- Em Exibição > Temas, importe `codigos/tema.json`, caso queira aplicar a identidade visual. Confirme as três páginas, cartões, seletores de período e mercado. Nos gráficos de produtos e países, selecione filtro Top N, 10, por Receita liquida; aplique. Escolha meses completos para comparar (dez/2011 parcial).
- Modelagem > Exibir como: teste `Gerente Reino Unido` e `Gerente Internacional` separadamente. Na página Mercados, confira países permitidos e salve capturas reais como `docs/rls_reino_unido.png` e `docs/rls_internacional.png`. Saia do modo de papel. Não invente evidências.
- Salve o PBIP e feche o Desktop. Se aparecer algum erro, use `INSTRUCOES_CLAUDE.md` para orientar a correção. O projeto foi revisado estaticamente, mas não executado no Desktop.

## 3. GitHub
A pasta inclui um repositório Git local com commits reais desta preparação. Você pode abrir no GitHub Desktop (File > Add local repository) e publicar como público, ou usar `PUBLICAR_GITHUB.cmd` com Git e GitHub CLI instalados. O script exige revisão dos resultados e evidências, além da confirmação da publicação. Não envie a planilha bruta nem a pasta de cache `.pbi`.

Antes de publicar: confira que não há dados pessoais, credenciais ou caminhos locais nos arquivos. `PREPARAR_PUBLICACAO.ps1` substitui o caminho da sua planilha por um caminho neutro no model.bim; depois de clonar em outra máquina, rode o instalador novamente. Caso o Desktop tenha convertido o modelo para TMDL, revise o caminho do parâmetro nesse formato manualmente. Confira o README e o histórico no GitHub. Copie o link do repositório público e envie no Moodle. A entrega final não foi enviada por este assistente.

## 4. Apresentação
Leia `apresentacao/roteiro.md`, ensaie os 15 minutos e abra o projeto do GitHub para a demonstração ao vivo. Mostre os números reais e explique as decisões. O professor prevê duplas e validação prévia do dataset; confirme se autorizou seu trabalho individual e aprovou a base. IA pode ser apoio, mas você deve entender e validar o trabalho conforme o enunciado.
