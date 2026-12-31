$ErrorActionPreference = "Stop"
$old = Join-Path (Get-Location) "IA_N3N3\dtproto"
if (Test-Path $old) { Remove-Item $old -Recurse -Force; Write-Host "[OK] Eliminado IA_N3N3\dtproto (binarios legacy)." -ForegroundColor Green }
else { Write-Host "[OK] No existe IA_N3N3\dtproto; nada que limpiar." -ForegroundColor Green }
$companion = Join-Path (Get-Location) "LIMPIAR_OBSOLETOS_V681.sh"
if (Test-Path $companion) { Remove-Item $companion -Force -ErrorAction SilentlyContinue }
$self = $MyInvocation.MyCommand.Path
Write-Host "[OK] Limpieza v6.81 completada." -ForegroundColor Cyan
Start-Sleep -Milliseconds 200
Remove-Item $self -Force -ErrorAction SilentlyContinue
