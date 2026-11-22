# Gera o executável final (pasta 04_EXECUTAVEL) e o instalador (pasta 05_INSTALADOR) do Bauru's Tour.
# Passo 1: extrai o código-fonte da 03_CODIGO_FONTE e publica o app (com o .NET incluso) na 04_EXECUTAVEL
# Passo 2: baixa o instalador do WebView2 para Dependencias
# Passo 3: compila o BaurusTour.iss -> BaurusTour-Setup-1.0.0.exe

$ErrorActionPreference = 'Stop'
$pasta = $PSScriptRoot
$raiz = Split-Path $pasta -Parent
Set-Location $pasta

function Parar($msg) {
    Write-Host ""
    Write-Host "ERRO: $msg" -ForegroundColor Red
    Write-Host ""
    exit 1
}

# ---------- 1. Código-fonte e publicação ----------
$zip = Join-Path $raiz "03_CODIGO_FONTE\BaurusTour_Codigo_Fonte.zip"
if (-not (Test-Path -LiteralPath $zip)) { Parar "Não achei o código-fonte em: $zip" }
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Parar "O comando 'dotnet' não foi encontrado. Instale o Visual Studio com a carga de trabalho 'Desenvolvimento para desktop com .NET'."
}

$temp = Join-Path $env:TEMP "BaurusTour_build"
if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
Write-Host "[1/3] Extraindo o código-fonte e publicando o app (pode demorar alguns minutos)..." -ForegroundColor Cyan
Expand-Archive -LiteralPath $zip -DestinationPath $temp
$projeto = Get-ChildItem -LiteralPath $temp -Recurse -Filter "BaurusTour.csproj" | Select-Object -First 1
if (-not $projeto) { Parar "O BaurusTour.csproj não está dentro do zip do código-fonte." }

$publicacao = Join-Path $temp "publicacao"
dotnet publish "$($projeto.FullName)" -c Release -r win-x64 --self-contained true -o "$publicacao"
if ($LASTEXITCODE -ne 0) { Parar "A publicação falhou. Veja as mensagens acima." }
if (-not (Test-Path -LiteralPath (Join-Path $publicacao "BaurusTour.exe"))) { Parar "O BaurusTour.exe não foi gerado." }
if (-not (Test-Path -LiteralPath (Join-Path $publicacao "Dados\pontos.json"))) { Parar "A pasta Dados não foi copiada para a publicação." }

# troca o programa da 04_EXECUTAVEL pela versão final (o LEIA-ME.pdf continua lá)
$exec = Join-Path $raiz "04_EXECUTAVEL\Bauru's Tour"
if (Test-Path -LiteralPath $exec) { Remove-Item -LiteralPath $exec -Recurse -Force }
New-Item -ItemType Directory -Path $exec | Out-Null
Copy-Item -Path (Join-Path $publicacao "*") -Destination $exec -Recurse -Force

# ---------- 2. WebView2 ----------
Write-Host "[2/3] Conferindo o instalador do WebView2..." -ForegroundColor Cyan
$webview = Join-Path $pasta "Dependencias\MicrosoftEdgeWebview2Setup.exe"
if (-not (Test-Path -LiteralPath $webview)) {
    try {
        Invoke-WebRequest -Uri "https://go.microsoft.com/fwlink/p/?LinkId=2124703" -OutFile $webview -UseBasicParsing
    } catch {
        Parar "Não consegui baixar o WebView2. Baixe o 'Evergreen Bootstrapper' em https://developer.microsoft.com/microsoft-edge/webview2/ e salve como Dependencias\MicrosoftEdgeWebview2Setup.exe"
    }
}

# ---------- 3. Inno Setup ----------
Write-Host "[3/3] Montando o instalador com o Inno Setup..." -ForegroundColor Cyan
$locais = @(
    "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
    "$env:ProgramFiles\Inno Setup 6\ISCC.exe",
    "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe"
)
$iscc = $locais | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc -and (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "Inno Setup não encontrado. Instalando pelo winget..." -ForegroundColor Yellow
    winget install --id JRSoftware.InnoSetup -e --accept-package-agreements --accept-source-agreements
    $iscc = $locais | Where-Object { Test-Path $_ } | Select-Object -First 1
}
if (-not $iscc) { Parar "Inno Setup 6 não encontrado. Baixe em https://jrsoftware.org/isdl.php, instale e rode de novo." }

& $iscc "/DPastaApp=$exec" (Join-Path $pasta "BaurusTour.iss")
if ($LASTEXITCODE -ne 0) { Parar "O Inno Setup não conseguiu gerar o instalador." }

Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "Pronto!" -ForegroundColor Green
Write-Host "  Executável: $exec\BaurusTour.exe" -ForegroundColor Green
Write-Host "  Instalador: $pasta\BaurusTour-Setup-1.0.0.exe" -ForegroundColor Green
Write-Host ""
