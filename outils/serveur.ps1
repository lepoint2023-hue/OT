# Petit serveur local pour tester la maquette : http://localhost:8765/
# Usage : powershell -ExecutionPolicy Bypass -File outils/serveur.ps1
param([int]$Port = 8765)
$root = [IO.Path]::GetFullPath((Split-Path $PSScriptRoot -Parent))
$types = @{ '.html' = 'text/html; charset=utf-8'; '.svg' = 'image/svg+xml'; '.png' = 'image/png'; '.jpg' = 'image/jpeg'; '.json' = 'application/json' }
$l = New-Object Net.HttpListener
$l.Prefixes.Add("http://localhost:$Port/")
$l.Start()
"Maquette disponible sur http://localhost:$Port/"
while ($l.IsListening) {
  $ctx = $l.GetContext()
  try {
    $rel = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath).TrimStart('/')
    if (-not $rel) { $rel = 'index.html' }
    $f = [IO.Path]::GetFullPath((Join-Path $root $rel))
    $ctx.Response.Headers.Add('Cache-Control', 'no-store')
    if ($f.StartsWith($root + '\') -and (Test-Path -LiteralPath $f -PathType Leaf)) {
      $b = [IO.File]::ReadAllBytes($f)
      $ct = $types[[IO.Path]::GetExtension($f).ToLower()]
      if (-not $ct) { $ct = 'application/octet-stream' }
      $ctx.Response.ContentType = $ct
      $ctx.Response.ContentLength64 = $b.Length
      if ($ctx.Request.HttpMethod -ne 'HEAD') { $ctx.Response.OutputStream.Write($b, 0, $b.Length) }
    } else { $ctx.Response.StatusCode = 404 }
  } catch { "Erreur : $($_.Exception.Message)" }
  finally { try { $ctx.Response.Close() } catch {} }
}
