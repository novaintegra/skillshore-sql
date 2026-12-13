# Ejecuta todas las lecciones en orden. Uso: .\run-all.ps1 [usuario]
param([string]$User = "postgres")
Set-Location $PSScriptRoot
Get-ChildItem -Directory -Filter "[0-9][0-9]-*" | Sort-Object Name | ForEach-Object {
    Write-Host "=== $($_.Name)"
    psql -U $User -v ON_ERROR_STOP=1 -q -f "$($_.FullName)\lesson.sql"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
