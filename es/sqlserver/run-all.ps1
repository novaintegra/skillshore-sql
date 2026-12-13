# Ejecuta todas las lecciones en orden.
Set-Location $PSScriptRoot
# Define la contraseña: $env:SQLCMDPASSWORD = "..."
Get-ChildItem -Directory -Filter "[0-9][0-9]-*" | Sort-Object Name | ForEach-Object {
    Write-Host "=== $($_.Name)"
    sqlcmd -S localhost -U sa -P $env:SQLCMDPASSWORD -C -b -f 65001 -i "$($_.FullName)\lesson.sql"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
