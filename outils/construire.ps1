# Reconstruit index.html (site public) a partir de src/maquette.html et des images de src/assets.
# Usage : powershell -ExecutionPolicy Bypass -File outils/construire.ps1
# (fichier volontairement sans accents : PowerShell 5.1 lit mal les scripts UTF-8 sans BOM)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$as = Join-Path $root 'src\assets'
$utf8 = New-Object Text.UTF8Encoding $false
function B64($f) { [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $as $f))) }

$html = [IO.File]::ReadAllText((Join-Path $root 'src\maquette.html'))
$html = $html.Replace('__BLASON_DATA__', (B64 'blason.jpg'))
$html = $html.Replace('__DAFF_DATA__', (B64 'daff.png')).Replace('__ROSE_DATA__', (B64 'rose.png'))
foreach ($n in 'daff', 'rose', 'tree') {
  $html = $html.Replace("__$($n.ToUpper())_PTS__", [IO.File]::ReadAllText((Join-Path $as "$n.json")))
}
if ($html -match '__[A-Z]+_(DATA|PTS)__') { throw "Element non remplace : $($Matches[0])" }
[IO.File]::WriteAllText((Join-Path $root 'index.html'), $html, $utf8)

# Version pour claude.ai (artifact) : sans squelette html/head/body, ajoute a la publication
$a = $html.Replace("`r`n", "`n")
$a = $a.Replace("<!doctype html>`n<html lang=`"fr`">`n<head>`n<meta charset=`"utf-8`">`n<meta name=`"viewport`" content=`"width=device-width,initial-scale=1`">`n", '')
$a = $a.Replace("</head>`n<body>`n", '').Replace("</body>`n</html>`n", '')
$a = $a.Replace('#top{left:16px;top:16px;', '#top{left:calc(16px + env(safe-area-inset-left,0px));top:calc(16px + env(safe-area-inset-top,0px));')
$a = $a.Replace('#info{right:16px;top:16px;', '#info{right:calc(16px + env(safe-area-inset-right,0px));top:calc(16px + env(safe-area-inset-top,0px));')
$a = $a.Replace('html,body{margin:0;height:100%;overflow:hidden;background:var(--bg);', 'html,body{margin:0;height:100%;overflow:hidden;background:var(--bg);color-scheme:light;')
$out = Join-Path $root 'build'
New-Item -ItemType Directory -Force $out | Out-Null
[IO.File]::WriteAllText((Join-Path $out 'ot-sainte-ode-3d.html'), $a, $utf8)

$left = ([regex]::Matches($a, '<(/?)(html|head|body)\b')).Count
"index.html : $($html.Length) caracteres / version claude.ai : $($a.Length) / balises squelette restantes : $left"
