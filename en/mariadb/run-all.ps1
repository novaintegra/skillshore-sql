# Runs every lesson in order.
Set-Location $PSScriptRoot
Get-ChildItem -Directory -Filter "[0-9][0-9]-*" | Sort-Object Name | ForEach-Object {
    Write-Host "=== $($_.Name)"
    Get-Content "$($_.FullName)\lesson.sql" -Raw -Encoding UTF8 | mariadb -u root -p
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
