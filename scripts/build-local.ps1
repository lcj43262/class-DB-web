param([switch]$Offline, [switch]$RunTests)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$runtime = Join-Path $projectRoot '.runtime'
$jdk = Join-Path $runtime 'zulu8.86.0.25-ca-jdk8.0.452-win_x64'
$maven = Join-Path $runtime 'apache-maven-3.9.16\bin\mvn.cmd'
if (!(Test-Path -LiteralPath "$jdk\bin\java.exe") -or !(Test-Path -LiteralPath $maven)) {
    throw 'Local Java 8 / Maven runtime is missing.'
}
$env:JAVA_HOME = $jdk
$env:PATH = "$jdk\bin;$env:PATH"
$mavenArgs = @('-B', '-ntp', "-Dmaven.repo.local=$runtime/maven-repository", 'clean', 'package')
if (!$RunTests) { $mavenArgs += '-DskipTests' }
if ($Offline) { $mavenArgs += '-o' }
Push-Location $projectRoot
try {
    & $maven @mavenArgs
    if ($LASTEXITCODE -ne 0) { throw "Maven build failed ($LASTEXITCODE)." }
} finally { Pop-Location }
