"""Calcula indicadores com as mesmas regras da consulta Base.m e gera slide final."""
from pathlib import Path
from decimal import Decimal, ROUND_HALF_EVEN
from collections import defaultdict
from datetime import datetime
from io import BytesIO
import json
from openpyxl import load_workbook
from reportlab.pdfgen import canvas
from pypdf import PdfReader, PdfWriter
ROOT=Path(__file__).resolve().parent

def calcular(path):
    wb=load_workbook(path, read_only=True, data_only=True)
    rows=iter(wb['Online Retail'].values)
    assert tuple(next(rows)) == ('InvoiceNo','StockCode','Description','Quantity','InvoiceDate','UnitPrice','CustomerID','Country'), 'Cabecalho inesperado'
    seen=set(); grupos=defaultdict(lambda: {'bruta':Decimal(0),'cancel':Decimal(0),'pedidos':set(),'clientes':set(),'uk':Decimal(0),'paises':defaultdict(Decimal),'produtos':defaultdict(Decimal)})
    raw=0; descartadas=0; duplicadas=0
    for row in rows:
        raw+=1
        p,s,d,q,t,u,c,k=row
        if p is None or s is None or not isinstance(t,datetime) or q is None or u is None:
            descartadas+=1; continue
        p=str(p).strip(); s=str(s).strip().upper(); d=str(d or '').strip() or 'Sem descricao'; c=str(c if c is not None else '').strip() or 'DESCONHECIDO'; k=str(k or '').strip() or 'Desconhecido'
        u=Decimal(str(u)).quantize(Decimal('0.0001'),rounding=ROUND_HALF_EVEN)
        if not p or not s or u<=0 or q==0:
            descartadas+=1; continue
        key=(p,s,d,q,t,u,c,k)
        if key in seen:
            duplicadas+=1; continue
        seen.add(key); cancel=p.upper().startswith('C') or q<0; v=abs(q)*u; signed=-v if cancel else v
        keys=['total',t.strftime('%Y-%m')]
        if datetime(2011,7,1)<=t<datetime(2011,10,1): keys.append('base_OKR')
        for name in keys:
            g=grupos[name]; g['cancel' if cancel else 'bruta']+=v
            if not cancel:
                g['pedidos'].add(p)
                if c!='DESCONHECIDO': g['clientes'].add(c)
            if k=='United Kingdom': g['uk']+=signed
            g['paises'][k]+=signed; g['produtos'][s]+=signed
    wb.close()
    def resumo(g):
        b=g['bruta']; n=b-g['cancel']; p=len(g['pedidos'])
        return dict(receita_bruta=float(b),cancelamentos=float(g['cancel']),receita_liquida=float(n),pedidos=p,ticket_medio=float(b/p) if p else None,taxa_cancelamento=float(g['cancel']/b) if b else None,participacao_internacional=float((n-g['uk'])/n) if n else None,clientes_identificados=len(g['clientes']),top_paises=[(k,float(v)) for k,v in sorted(g['paises'].items(),key=lambda x:-x[1])[:10]],top_produtos=[(k,float(v)) for k,v in sorted(g['produtos'].items(),key=lambda x:-x[1])[:10]])
    return {'linhas_originais':raw,'linhas_tratadas':len(seen),'linhas_invalidas':descartadas,'linhas_duplicadas':duplicadas,'periodos':{k:resumo(v) for k,v in sorted(grupos.items())}}

def gerar_slide(result):
    g=result['periodos']['total']; money=lambda x: 'GBP '+f'{x:,.2f}'.replace(',','_').replace('.',',').replace('_','.')
    pct=lambda x: f'{100*x:.2f}%'.replace('.',',') if x is not None else 'N/D'
    src=ROOT/'apresentacao/slides_preliminares.pdf'; out=ROOT/'apresentacao/slides.pdf'; reader=PdfReader(src); writer=PdfWriter()
    for page in reader.pages[:-1]: writer.add_page(page)
    w,h=map(float,(reader.pages[-1].mediabox.width,reader.pages[-1].mediabox.height)); buf=BytesIO(); c=canvas.Canvas(buf,pagesize=(w,h)); c.setFillColor('#102438'); c.rect(0,0,w,h,fill=1,stroke=0); c.setFillColor('#55D6BE'); c.setFont('Helvetica-Bold',18); c.drawString(42,h-45,'06 | Resultados e decisões'); c.setFillColor('#FFFFFF'); c.setFont('Helvetica-Bold',25); c.drawString(42,h-90,'Desempenho comercial histórico'); c.setFont('Helvetica',16)
    lines=[f"Receita líquida: {money(g['receita_liquida'])} | Pedidos: {g['pedidos']:,}",f"Ticket médio: {money(g['ticket_medio'])} | Cancelamentos: {pct(g['taxa_cancelamento'])}",f"Participação internacional: {pct(g['participacao_internacional'])}",f"Clientes identificados: {g['clientes_identificados']:,}",f"Mercado líder: {g['top_paises'][0][0]} | Produto líder: {g['top_produtos'][0][0]}",'Priorizar mercados e produtos líderes; monitorar cancelamentos.']
    for i,line in enumerate(lines): c.drawString(42,h-133-i*34,line)
    c.setFont('Helvetica',10); c.drawString(42,24,'UCI Online Retail | Cálculo independente; conferir no Power BI antes da entrega.'); c.save(); buf.seek(0); writer.add_page(PdfReader(buf).pages[0]); writer.write(out)

if __name__=='__main__':
    path=next((ROOT/'data').rglob('Online Retail.xlsx'),None)
    if path is None: raise SystemExit('Baixe a planilha original antes de executar.')
    r=calcular(path)
    assert r['linhas_originais']==541909, 'A base oficial UCI deve ter 541909 registros (sem cabecalho). Confira a origem.'
    assert r['linhas_originais']==r['linhas_tratadas']+r['linhas_invalidas']+r['linhas_duplicadas']
    (ROOT/'docs/resultados.json').write_text(json.dumps(r,ensure_ascii=False,indent=2),encoding='utf-8')
    b=r['periodos']['base_OKR']; g=r['periodos']['total']
    fmt=lambda v: f'{v:,.2f}'.replace(',','X').replace('.',',').replace('X','.')
    rows=[('Receita líquida (GBP)','receita_liquida',1.10,0,False),('Pedidos','pedidos',1.08,0,False),('Ticket médio (GBP)','ticket_medio',1.02,0,False),('Participação internacional','participacao_internacional',1,.02,True),('Taxa de cancelamento','taxa_cancelamento',1,-.01,True),('Clientes identificados','clientes_identificados',1.05,0,False)]
    from math import ceil
    out=['# Resultados calculados a partir da base UCI','', 'Cálculo independente em Python para reconciliação; o ETL oficial permanece no Power Query. Conferir no Desktop antes de publicar.', '',f"Linhas originais: {r['linhas_originais']}; inválidas: {r['linhas_invalidas']}; duplicadas: {r['linhas_duplicadas']}; tratadas: {r['linhas_tratadas']}.",'','| KPI | Histórico completo | Jul–set/2011 (base OKR) | Meta proposta |','|---|---:|---:|---:|']
    for label,k,m,a,pct in rows:
        f=lambda x: (fmt(100*x)+'%') if pct else (str(int(x)) if k in ('pedidos','clientes_identificados') else fmt(x))
        target=max(0,b[k]*m+a)
        if k in ('pedidos','clientes_identificados'): target=ceil(target)
        out.append(f'| {label} | {f(g[k])} | {f(b[k])} | {f(target)} |')
    out+=['','## Destaques',f"Mercado líder: {g['top_paises'][0][0]}; código de produto líder: {g['top_produtos'][0][0]}.", 'Dezembro/2011 está incompleto; não comparar diretamente com novembro. Metas são propostas, não resultados realizados.','']
    (ROOT/'docs/resultados.md').write_text('\n'.join(out),encoding='utf-8')
    gerar_slide(r)
    print('Resultados, linha de base dos OKRs e slides gerados. Compare com o Power BI.')
