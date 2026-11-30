$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8765
$url = "http://127.0.0.1:$port/index.html"
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
  Write-Host 'Python est requis pour le serveur local.' -ForegroundColor Red
  Read-Host 'Appuyer sur Entrée pour fermer'
  exit 1
}
$server = Start-Process python -ArgumentList '-m','http.server',$port -WorkingDirectory $root -PassThru
try {
  Start-Sleep -Milliseconds 700
  Start-Process $url
  Write-Host "VoltCore est disponible sur $url" -ForegroundColor Green
  Write-Host 'Fermer cette fenêtre pour arrêter VoltCore.'
  Wait-Process -Id $server.Id
} finally {
  if ($server -and -not $server.HasExited) { Stop-Process -Id $server.Id -Force }
}
