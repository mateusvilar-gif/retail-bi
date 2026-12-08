$ErrorActionPreference='Stop'
$bim=Join-Path $PSScriptRoot 'pbip/Retail.SemanticModel/model.bim'
if (-not (Test-Path $bim)) { throw 'Modelo BIM nao encontrado; se convertido para TMDL, revise o parametro CaminhoArquivo manualmente antes de publicar.' }
$m=Get-Content $bim -Raw -Encoding UTF8 | ConvertFrom-Json
$param=$m.model.expressions | Where-Object name -eq 'CaminhoArquivo'
if (-not $param) { throw 'Parametro CaminhoArquivo nao encontrado.' }
$param.expression='"C:\RetailBI\data\Online Retail.xlsx" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]'
[IO.File]::WriteAllText($bim, ($m | ConvertTo-Json -Depth 100), (New-Object System.Text.UTF8Encoding($false)))
Write-Host 'Caminho local removido do modelo para publicacao. Execute FINALIZAR_DADOS.cmd novamente para abrir em outra pasta.'
