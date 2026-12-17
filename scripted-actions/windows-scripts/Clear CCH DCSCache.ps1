# Clear-CCH-DCSCache-AVDStartup.ps1
# Purpose: Clear CCH Axcess DCS cache at AVD session host startup before users log in.
# Recommended execution: Scheduled Task running as SYSTEM at startup.

$ServiceName = "CCH Axcess DCS Service"
$DcsPath = "C:\ProgramData\WK\DCS"
$LogDir = "C:\ProgramData\WK\Logs"
$LogPath = Join-Path $LogDir "DCSCacheClear-AVD.log"

# Safety setting:
# If users are already logged on, the script will skip clearing the cache.
$SkipIfUsersLoggedOn = $true

function Write-Log {
    param([string]$Message)

    if (-not (Test-Path $LogDir)) {
        New-Item -Path $LogDir -ItemType Directory -Force | Out-Null }

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogPath -Value "$Timestamp - $Message"
}

function Get-LoggedOnUserCount {
    try {
        $sessions = quser 2>$null

        if ($LASTEXITCODE -ne 0 -or $null -eq $sessions) { return 0 }

        # Skip header row and count user sessions.
        return (($sessions | Select-Object -Skip 1) | Measure-Object).Count } catch { Write-Log "Unable to query logged-on users. Error: $($_.Exception.Message)"
        return 999
    }
}

Write-Log "Starting CCH Axcess DCS cache clear startup process."

if ($SkipIfUsersLoggedOn) {
    $UserCount = Get-LoggedOnUserCount

    if ($UserCount -gt 0) {
        Write-Log "Detected $UserCount logged-on user session(s). Skipping DCS cache clear."
        exit 0
    }

    Write-Log "No logged-on user sessions detected. Continuing."
}

try {
    $service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue

    if ($null -eq $service) {
        Write-Log "Service not found: $ServiceName"
        exit 1
    }

if ($service.Status -ne "Stopped") {
    Write-Log "Stopping service: $ServiceName"
    Stop-Service -Name $ServiceName -Force -ErrorAction Stop 
}

if (Test-Path $DcsPath) {
    Write-Log "Clearing DCS cache contents from: $DcsPath"

    Get-ChildItem -Path $DcsPath -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

    Write-Log "DCS cache contents deleted."
    }
    else {
        Write-Log "DCS path not found: $DcsPath"
    }

    Write-Log "Starting service: $ServiceName"
    Start-Service -Name $ServiceName -ErrorAction Stop

    Write-Log "CCH Axcess DCS cache clear completed successfully."
    exit 0
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"

    try {
        Start-Service -Name $ServiceName -ErrorAction SilentlyContinue Write-Log "Attempted to restart service after error."
    }
    catch {
        Write-Log "Failed to restart service after error: $($_.Exception.Message)"
    }
    exit 1
}
