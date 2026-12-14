param([switch]$Enable,[switch]$Disable,[switch]$Check)
$ErrorActionPreference = 'Stop'
$task = 'VisaFiling-GitHub-Update'
$dir = Join-Path $env:LOCALAPPDATA 'VisaFilingUpdater'
$scriptFile = Join-Path $dir 'AutoUpdate.ps1'
$stamp = Join-Path $dir 'revision.txt'
if ($Disable) {
    Unregister-ScheduledTask -TaskName $task -Confirm:$false
    return
}
$git = (Get-Command git.exe).Source
$codex = (Get-Command codex.exe).Source
$env:GIT_TERMINAL_PROMPT = '0'
$url = 'https://github.com/johnz02/visa-plugins.git'
$ref = & $git -c credential.interactive=false ls-remote --exit-code $url refs/heads/main
if ($LASTEXITCODE -ne 0 -or $ref -notmatch '^([a-f0-9]{40})\s') { throw 'Cannot read main' }
$revision = $Matches[1]
if ($Check) { Write-Output $revision; return }
New-Item -ItemType Directory -Path $dir -Force | Out-Null
if ($Enable -or !(Test-Path $stamp) -or (Get-Content $stamp -Raw).Trim() -ne $revision) {
    & $codex plugin marketplace upgrade visa-local
    if ($LASTEXITCODE -ne 0) { throw 'Marketplace refresh failed' }
    & $codex plugin add visa-filing@visa-local
    if ($LASTEXITCODE -ne 0) { throw 'Plugin update failed' }
    Set-Content $stamp $revision
}
if ($Enable) {
    if ($PSCommandPath -ne $scriptFile) { Copy-Item $PSCommandPath $scriptFile -Force }
    $action = New-ScheduledTaskAction -Execute (Get-Process -Id $PID).Path -Argument ('-NoProfile -NonInteractive -WindowStyle Hidden -File "' + $scriptFile + '"')
    $trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).AddHours(1) -RepetitionInterval (New-TimeSpan -Hours 1)
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 10)
    Register-ScheduledTask -TaskName $task -Action $action -Trigger $trigger -Settings $settings -Description 'Check johnz02/visa-plugins main hourly and refresh the visa plugin on changes.' -Force
}
