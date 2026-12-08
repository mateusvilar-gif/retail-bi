$ErrorActionPreference = 'Stop'
$dest = Join-Path $PSScriptRoot 'data'
New-Item -ItemType Directory -Force $dest | Out-Null
$file = Get-ChildItem $dest -Recurse -Filter 'Online Retail.xlsx' | Select-Object -First 1
if (-not $file) {
    $zip = Join-Path $dest 'online-retail.zip'
    if (-not (Test-Path $zip)) {
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -UseBasicParsing -Uri 'https://archive.ics.uci.edu/static/public/352/online+retail.zip' -OutFile "$zip.part"
            Move-Item "$zip.part" $zip -Force
        } catch { throw 'Download falhou. Baixe o ZIP oficial em https://archive.ics.uci.edu/dataset/352/online+retail e extraia Online Retail.xlsx na pasta data; execute novamente.' }
    }
    Expand-Archive -Path $zip -DestinationPath $dest -Force
    $file = Get-ChildItem $dest -Recurse -Filter 'Online Retail.xlsx' | Select-Object -First 1
}
if (-not $file) { throw 'Planilha nao encontrada na pasta data.' }
$bim = Join-Path $PSScriptRoot 'pbip/Retail.SemanticModel/model.bim'
$model = Get-Content $bim -Raw -Encoding UTF8 | ConvertFrom-Json
# M aceita barras invertidas literais; nao gravar o caminho de outra maquina no repositorio.
($model.model.expressions | Where-Object name -eq 'CaminhoArquivo').expression = ('"' + $file.FullName.Replace('"','""') + '" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]')
$json = $model | ConvertTo-Json -Depth 100
[IO.File]::WriteAllText($bim, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Host 'Base local preparada; parametro CaminhoArquivo atualizado.'
