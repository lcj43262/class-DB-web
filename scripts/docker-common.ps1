$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent

function Invoke-ProjectDocker {
    $DockerArgs = @($args)
    if (Get-Command docker -ErrorAction SilentlyContinue) {
        Push-Location $projectRoot
        try { & docker @DockerArgs; $dockerExit = $LASTEXITCODE }
        finally { Pop-Location }
    } else {
        # The optional project-local WSL engine is a host environment, not part of the submission.
        if ($projectRoot -notmatch '^([A-Za-z]):\\(.*)$') { throw 'WSL startup requires a project on a local Windows drive.' }
        $linuxPath = '/mnt/' + $Matches[1].ToLowerInvariant() + '/' + $Matches[2].Replace('\', '/')
        & wsl -d class-db-docker -- sh -c 'docker info >/dev/null 2>&1 || { nohup dockerd >/var/log/class-db-docker.log 2>&1 </dev/null & sleep 3; }'
        & wsl -d class-db-docker --cd $linuxPath -- docker @DockerArgs
        $dockerExit = $LASTEXITCODE
    }
    if ($dockerExit -ne 0) { throw "Docker failed ($dockerExit)." }
}
