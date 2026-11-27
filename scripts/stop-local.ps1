. (Join-Path $PSScriptRoot 'docker-common.ps1')
# Keep named volumes so database rows and uploaded images survive a restart.
Invoke-ProjectDocker compose down
Write-Host 'Project containers stopped; database and uploaded images retained.'
