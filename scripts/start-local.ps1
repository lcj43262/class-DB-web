param([switch]$Rebuild)
. (Join-Path $PSScriptRoot 'docker-common.ps1')
Invoke-ProjectDocker compose config --quiet
if ($Rebuild) { Invoke-ProjectDocker compose up -d --build --wait --wait-timeout 300 }
else { Invoke-ProjectDocker compose up -d --wait --wait-timeout 300 }
Write-Host 'Running: http://localhost:8080/ggbond/login.jsp'
Write-Host 'Demo password: Demo123!'
Write-Host 'Admin: admin | Doctor: 10001 | Patient: 110101199001011234'
