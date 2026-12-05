# Gera css/tailwind.css com todas as classes do Tailwind usadas no index.html.
# Rode depois de usar uma classe nova do Tailwind ou de mudar o tailwind.config.js:
#   powershell -ExecutionPolicy Bypass -File ferramentas\gerar-css.ps1
# Usa o Microsoft Edge (Windows), sem precisar de Node.
# Com Node instalado, o mesmo resultado sai de:
#   npx tailwindcss@3 -c tailwind.config.js -i ferramentas/entrada.css -o css/tailwind.css --minify
param([string]$Projeto = (Split-Path $PSScriptRoot -Parent))

$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") |
  Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw 'Microsoft Edge nao encontrado.' }

$html = [IO.File]::ReadAllText((Join-Path $Projeto 'index.html'))
# o CSS que fica dentro do index.html nao conta como uso de classe
$html = [regex]::Replace($html, '<style[\s\S]*?</style>', '')
# toda palavra do index.html vira candidata a classe; o Tailwind so gera CSS das que existem
$palavras = [regex]::Split($html, '[\s"''`<>]+') | Where-Object { $_ -match '^[!-~]{1,120}$' } | Sort-Object -Unique
$config = [IO.File]::ReadAllText((Join-Path $Projeto 'tailwind.config.js')) -replace 'module\.exports\s*=', 'tailwind.config ='
$classes = [Security.SecurityElement]::Escape(($palavras -join ' '))

$tmp = Join-Path $env:TEMP ('lsk-css-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Force $tmp | Out-Null
try {
  $pagina = Join-Path $tmp 'pagina.html'
  $conteudo = "<!DOCTYPE html><html><head><script src='https://cdn.tailwindcss.com'></script><script>$config</script></head><body><div class=`"$classes`"></div></body></html>"
  [IO.File]::WriteAllText($pagina, $conteudo, (New-Object Text.UTF8Encoding $false))
  $dom = & $edge --headless=new --disable-gpu --virtual-time-budget=10000 --user-data-dir="$tmp\perfil" --dump-dom ([Uri]$pagina).AbsoluteUri 2>$null | Out-String
  $css = [regex]::Matches($dom, '<style[^>]*>([\s\S]*?)</style>') | ForEach-Object { $_.Groups[1].Value } | Where-Object { $_ -match '--tw-' } | Select-Object -First 1
  if (-not $css -or $css.Length -lt 5000) { throw 'O Tailwind nao gerou o CSS (sem internet?). Nada foi alterado.' }
  $css = [Net.WebUtility]::HtmlDecode($css)
  $cabeca = "/* Gerado por ferramentas/gerar-css.ps1 a partir do index.html e do tailwind.config.js. Nao edite a mao. */`n"
  $saida = Join-Path $Projeto 'css\tailwind.css'
  [IO.File]::WriteAllText($saida, $cabeca + $css.Trim() + "`n", (New-Object Text.UTF8Encoding $false))
  "css/tailwind.css gerado ($([Math]::Round((Get-Item $saida).Length / 1KB)) KB)."
  & (Join-Path $PSScriptRoot 'montar-css.ps1') -Projeto $Projeto
} finally {
  Start-Sleep -Milliseconds 500
  Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
