# Junta css/tailwind.css e css/estilo.css, minifica e coloca dentro do index.html
# (assim o navegador nao espera arquivos de CSS para desenhar a pagina).
# Rode depois de mudar css/estilo.css:
#   powershell -ExecutionPolicy Bypass -File ferramentas\montar-css.ps1
param([string]$Projeto = (Split-Path $PSScriptRoot -Parent))

$utf8 = New-Object Text.UTF8Encoding $false
$css = ('css\tailwind.css', 'css\estilo.css' | ForEach-Object { [IO.File]::ReadAllText((Join-Path $Projeto $_), $utf8) }) -join "`n"
$css = [regex]::Replace($css, '/\*[\s\S]*?\*/', '')
$css = [regex]::Replace($css, '\s+', ' ')
$css = [regex]::Replace($css, ' ?([{};,]) ?', '$1')
$css = $css.Replace(';}', '}').Trim()

$arquivo = Join-Path $Projeto 'index.html'
$html = [IO.File]::ReadAllText($arquivo, $utf8)
$marcas = [regex]'(<!-- css:inicio[^>]*-->)[\s\S]*?(<!-- css:fim -->)'
if (-not $marcas.IsMatch($html)) { throw 'Marcas "css:inicio" e "css:fim" nao encontradas no index.html. Nada foi alterado.' }
$html = $marcas.Replace($html, { param($m) $m.Groups[1].Value + '<style>' + $css + '</style>' + $m.Groups[2].Value }, 1)
[IO.File]::WriteAllText($arquivo, $html, $utf8)
"CSS colocado no index.html ($([Math]::Round($css.Length / 1KB)) KB)."
