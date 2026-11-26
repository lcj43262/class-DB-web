param([switch]$Rebuild)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$runtime = Join-Path $projectRoot '.runtime'
$dbRuntime = $runtime
$local = Join-Path $projectRoot 'local'
$jdk = Join-Path $runtime 'zulu8.86.0.25-ca-jdk8.0.452-win_x64'
$tomcat = Join-Path $runtime 'apache-tomcat-9.0.124'
$mysql = Join-Path $dbRuntime 'mysql-5.7.44-winx64'
$data = Join-Path $dbRuntime 'mysql-data'
$deploy = Join-Path $tomcat 'webapps\ggbond'
$url = 'http://localhost:8080/ggbond/login.jsp'

function Test-LocalPort([int]$Port) {
    $socket = New-Object Net.Sockets.TcpClient
    try { $socket.Connect('127.0.0.1', $Port); return $true }
    catch { return $false }
    finally { $socket.Dispose() }
}
function Read-OwnedProcess([string]$PidFile, [string]$Executable) {
    if (!(Test-Path -LiteralPath $PidFile)) { return $null }
    $savedPid = [int]([IO.File]::ReadAllText($PidFile).Trim())
    $runningProcess = Get-Process -Id $savedPid -ErrorAction SilentlyContinue
    if ($runningProcess -and $runningProcess.Path -eq $Executable) { return $runningProcess }
    return $null
}
function Invoke-DatabaseFile([bool]$Bootstrap) {
    $info = New-Object Diagnostics.ProcessStartInfo
    $info.FileName = Join-Path $mysql 'bin\mysql.exe'
    if ($Bootstrap) {
        $info.Arguments = '--no-defaults --host=127.0.0.1 --port=3306 --user=root --default-character-set=utf8mb4'
    } else {
        $info.Arguments = '--defaults-file="' + (Join-Path $dbRuntime 'mysql-client.ini') + '"'
    }
    $info.UseShellExecute = $false
    $info.CreateNoWindow = $true
    $info.RedirectStandardInput = $true
    $info.RedirectStandardOutput = $true
    $info.RedirectStandardError = $true
    $info.StandardInputEncoding = New-Object Text.UTF8Encoding($false)
    $sqlProcess = New-Object Diagnostics.Process
    $sqlProcess.StartInfo = $info
    [void]$sqlProcess.Start()
    $sqlProcess.StandardInput.Write([IO.File]::ReadAllText((Join-Path $local 'init-demo.sql')))
    $sqlProcess.StandardInput.Close()
    $stdout = $sqlProcess.StandardOutput.ReadToEnd()
    $stderr = $sqlProcess.StandardError.ReadToEnd()
    $sqlProcess.WaitForExit()
    if ($sqlProcess.ExitCode -ne 0) { throw "Database initialization failed: $stderr $stdout" }
    $sqlProcess.Dispose()
}

foreach ($required in @("$jdk\bin\java.exe", "$tomcat\bin\bootstrap.jar", "$mysql\bin\mysqld.exe")) {
    if (!(Test-Path -LiteralPath $required)) { throw "Missing runtime: $required" }
}
New-Item -ItemType Directory -Path $runtime -Force | Out-Null
New-Item -ItemType Directory -Path $dbRuntime -Force | Out-Null
Copy-Item -LiteralPath "$local\mysql-client.ini" -Destination "$dbRuntime\mysql-client.ini" -Force
$javaExe = Join-Path $jdk 'bin\java.exe'
$tomcatPidFile = Join-Path $runtime 'tomcat.pid'
$existingTomcat = Read-OwnedProcess $tomcatPidFile $javaExe
if ($existingTomcat) {
    if (!$Rebuild) { Write-Host "Already running: $url"; return }
    & (Join-Path $PSScriptRoot 'stop-local.ps1') -WebOnly
}
if (Test-LocalPort 8080) { throw 'Port 8080 is occupied by another process.' }

$mysqldExe = Join-Path $mysql 'bin\mysqld.exe'
$mysqlPidFile = Join-Path $dbRuntime 'mysql.pid'
$existingMysql = Read-OwnedProcess $mysqlPidFile $mysqldExe
if (!$existingMysql) {
    if (Test-LocalPort 3306) { throw 'Port 3306 is occupied by another database. No changes were made to it.' }
    $mysqlForward = $mysql.Replace('\','/')
    $dataForward = $data.Replace('\','/')
    $errorForward = (Join-Path $dbRuntime 'mysql-error.log').Replace('\','/')
    $ini = @"
[mysqld]
basedir="$mysqlForward"
datadir="$dataForward"
bind-address=127.0.0.1
port=3306
character-set-server=utf8mb4
collation-server=utf8mb4_unicode_ci
lower_case_table_names=1
default-time-zone=+08:00
explicit_defaults_for_timestamp=1
log_syslog=0
log-error="$errorForward"
"@
    $iniPath = Join-Path $dbRuntime 'my.ini'
    [IO.File]::WriteAllText($iniPath, $ini, (New-Object Text.UTF8Encoding($false)))
    if (!(Test-Path -LiteralPath "$data\mysql")) {
        Write-Host 'Initializing the project-local MySQL data directory...'
        & $mysqldExe "--defaults-file=$iniPath" --initialize-insecure
        if ($LASTEXITCODE -ne 0) { throw "MySQL initialization failed. See $dbRuntime\mysql-error.log" }
    }
    $dbProcess = Start-Process -FilePath $mysqldExe -ArgumentList "--defaults-file=`"$iniPath`"" -WorkingDirectory $mysql -WindowStyle Hidden -PassThru
    [IO.File]::WriteAllText($mysqlPidFile, [string]$dbProcess.Id)
    $ready = $false
    for ($attempt = 0; $attempt -lt 60; $attempt++) {
        if (Test-LocalPort 3306) { $ready = $true; break }
        if ($dbProcess.HasExited) { throw "MySQL exited. See $dbRuntime\mysql-error.log" }
        Start-Sleep -Milliseconds 500
    }
    if (!$ready) { throw "MySQL startup timed out. See $dbRuntime\mysql-error.log" }
}
$initialized = Join-Path $dbRuntime 'demo-initialized.txt'
if (!(Test-Path -LiteralPath $initialized)) {
    try { Invoke-DatabaseFile $false }
    catch { Invoke-DatabaseFile $true }
    [IO.File]::WriteAllText($initialized, 'Local demonstration database initialized.')
}

$buildOutput = Join-Path $runtime 'build\hospital-1.0-SNAPSHOT'
if ($Rebuild -or !(Test-Path -LiteralPath "$buildOutput\WEB-INF\classes\com\hospital\web\filter\RequestSessionFilter.class")) {
    & (Join-Path $PSScriptRoot 'build-local.ps1')
}
# Clean generated classes and JARs so moved servlets cannot remain registered.
foreach ($relativeDirectory in @('WEB-INF\classes', 'WEB-INF\lib')) {
    $generatedDirectory = [IO.Path]::GetFullPath((Join-Path $deploy $relativeDirectory))
    $deploymentRoot = [IO.Path]::GetFullPath($deploy)
    if (!$generatedDirectory.StartsWith($deploymentRoot + [IO.Path]::DirectorySeparatorChar)) {
        throw 'Generated deployment directory escaped the application root.'
    }
    if (Test-Path -LiteralPath $generatedDirectory) {
        Remove-Item -LiteralPath $generatedDirectory -Recurse -Force
    }
}
New-Item -ItemType Directory -Path $deploy -Force | Out-Null
Copy-Item -Path "$buildOutput\*" -Destination $deploy -Recurse -Force
New-Item -ItemType Directory -Path "$deploy\images\uploads" -Force | Out-Null

$serverXml = Join-Path $tomcat 'conf\server.xml'
$serverText = [IO.File]::ReadAllText($serverXml)
$serverText = $serverText.Replace('<Connector port="8080"', '<Connector address="127.0.0.1" URIEncoding="UTF-8" port="8080"')
[IO.File]::WriteAllText($serverXml, $serverText, (New-Object Text.UTF8Encoding($false)))
$javaArgs = @(
    "-Dcatalina.home=`"$tomcat`"", "-Dcatalina.base=`"$tomcat`"",
    "-Djava.io.tmpdir=`"$tomcat\temp`"", '-Dfile.encoding=UTF-8', '-Duser.timezone=Asia/Shanghai',
    '-Djava.util.logging.manager=org.apache.juli.ClassLoaderLogManager',
    "-Djava.util.logging.config.file=`"$tomcat\conf\logging.properties`"",
    '-classpath', "`"$tomcat\bin\bootstrap.jar;$tomcat\bin\tomcat-juli.jar`"",
    'org.apache.catalina.startup.Bootstrap', 'start'
)
$webProcess = Start-Process -FilePath $javaExe -ArgumentList $javaArgs -WorkingDirectory $tomcat -WindowStyle Hidden -PassThru -RedirectStandardOutput "$runtime\tomcat-stdout.log" -RedirectStandardError "$runtime\tomcat-stderr.log"
[IO.File]::WriteAllText($tomcatPidFile, [string]$webProcess.Id)
$ready = $false
for ($attempt = 0; $attempt -lt 60; $attempt++) {
    try {
        $response = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2
        if ($response.StatusCode -eq 200) { $ready = $true; break }
    } catch { }
    if ($webProcess.HasExited) { throw "Tomcat exited. See $runtime\tomcat-stderr.log" }
    Start-Sleep -Milliseconds 500
}
if (!$ready) { throw "Web startup timed out. See $runtime\tomcat-stderr.log" }
Write-Host "Running: $url"
Write-Host 'Demo password: Demo123!'
Write-Host 'Admin: admin  |  Doctor: 10001  |  Patient: 110101199001011234'
