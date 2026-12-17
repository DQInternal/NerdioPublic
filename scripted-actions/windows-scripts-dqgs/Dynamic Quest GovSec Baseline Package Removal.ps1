<#
.SYNOPSIS
    This script removes noncompliant GCC High apps identified via DQ Windows Baseline

.DESCRIPTION
    This script removes noncompliant GCC High apps identified via DQ Windows Baseline
    

.EXECUTION MODE NMM
    Individual

.TAGS
    Nerdio, OS, AVD, Services
#>

$searchquery = @(
    "*Copilot*",
    "*Xbox*",
    "*Gaming*",
#   "*Outlook*", - Requested by leadership to retain New Outlook for GCC High users
    "*Zune*",
    "*Bing*",
    "*YourPhone*",
    "*QuickAssist*",
    "*Clipchamp*",
    "*Todo*",
    "*WindowsCamera*",
    "*WindowsFeedbackHub*",
    "*WindowsSoundRecorder*",
    "*GetHelp*",
    "*WindowsAlarms*",
    "*WindowsStore*"
)

foreach ($queryelement in $searchquery) {
    $packagelist = Get-AppxPackage $queryelement
        foreach ($package in $packagelist) {
            $packageToDelete = $package.PackageFullName
            Write-Output $packageToDelete
            Remove-AppxPackage -Package $packageToDelete -AllUsers
        }
}

$serviceQuery = @(
        "GameInputRedistService",
        "GameInputSvc",
        "XblGameSave"
)

foreach ($serviceQueryElement in $serviceQuery) {
    Get-Service -Name $serviceQueryElement | Stop-Service -PassThru | Set-Service -StartupType Disabled
}