param([switch]$WebOnly)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$runtime = Join-Path $projectRoot '.runtime'
$dbRuntime = $runtime
$java = Join-Path $runtime 'zulu8.86.0.25-ca-jdk8.0.452-win_x64\bin\java.exe'
$tomcat = Join-Path $runtime 'apache-tomcat-9.0.124'
$mysql = Join-Path $dbRuntime 'mysql-5.7.44-winx64\bin\mysqladmin.exe'

function Get-OwnedProcess([string]$PidPath, [string]$Executable) {
    if (!(Test-Path -LiteralPath $PidPath)) { return $null }
    $savedPid = [int]([IO.File]::ReadAllText($PidPath).Trim())
    $runningProcess = Get-Process -Id $savedPid -ErrorAction SilentlyContinue
    if ($runningProcess -and $runningProcess.Path -eq $Executable) { return $runningProcess }
    return $null
}
$webProcess = Get-OwnedProcess "$runtime\tomcat.pid" $java
if ($webProcess) {
    & $java "-Dcatalina.home=$tomcat" "-Dcatalina.base=$tomcat" -classpath "$tomcat\bin\bootstrap.jar;$tomcat\bin\tomcat-juli.jar" org.apache.catalina.startup.Bootstrap stop
    if (!$webProcess.WaitForExit(15000)) { throw 'Tomcat did not stop in time; no forced termination was performed.' }
    Write-Host 'Tomcat stopped.'
}
if (!$WebOnly) {
    $dbProcess = Get-OwnedProcess "$dbRuntime\mysql.pid" "$dbRuntime\mysql-5.7.44-winx64\bin\mysqld.exe"
    if ($dbProcess) {
        & $mysql "--defaults-file=$dbRuntime\mysql-client.ini" shutdown
        if ($LASTEXITCODE -ne 0) { throw 'MySQL shutdown failed.' }
        if (!$dbProcess.WaitForExit(15000)) { throw 'MySQL did not stop in time.' }
        Write-Host 'MySQL stopped.'
    }
}
