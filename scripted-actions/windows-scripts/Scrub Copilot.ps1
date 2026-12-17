<#
.SYNOPSIS
    This script removes Copilot and related functions
.DESCRIPTION
    This script removes Copilot and related functions
    

.EXECUTION MODE NMM
    Individual with restart

.TAGS
    Nerdio, AVD, Services
#>

# =========================================================================
# 1. KILL & DEPROVISION THE APPX PACKAGES (All Users & Future Profiles)
# =========================================================================
Write-Output "Deprovisioning Copilot packages..."

# Clear active user packages safely
Get-AppxPackage -AllUsers -Name "Microsoft.Copilot" | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
Get-AppxPackage -AllUsers -Name "Microsoft.Windows.Ai.Copilot.Provider" | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
Get-AppxPackage -AllUsers -Name "Microsoft.MicrosoftOfficeHub*" | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue

# Hard deprovision from the OS image index to stop auto-reinstallation on new profile generation
Get-AppProvisionedPackage -Online | Where-Object {$_.DisplayName -like "*Copilot*"} | Remove-AppProvisionedPackage -Online -ErrorAction SilentlyContinue

# Block the package completely from provisioning store
if (!(Test-Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Copilot_8wekyb3d8bbwe")) {
    New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Copilot_8wekyb3d8bbwe" -Force | Out-Null
}

# =========================================================================
# 2. ENFORCE HKLM MACHINE-WIDE SYSTEM POLICIES
# =========================================================================
Write-Output "Enforcing machine-wide registry kill-switches..."

$Policies = @(
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot"; Name = "TurnOffWindowsCopilot"; Value = 1 }, #
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI";     Name = "RemoveMicrosoftCopilotApp"; Value = 1 }, #
    @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent";  Name = "DisableCopilotPinScreen"; Value = 1 }  #
)

foreach ($Policy in $Policies) {
    if (!(Test-Path $Policy.Path)) {
        New-Item -Path $Policy.Path -Force | Out-Null
    }
    New-ItemProperty -Path $Policy.Path -Name $Policy.Name -Value $Policy.Value -PropertyType DWORD -Force | Out-Null
}

# =========================================================================
# 3. FORCE NETWORK LEVEL/BLOCK OF M365 SIDEBARS
# =========================================================================
Write-Output "Enforcing Microsoft 365 / Office Connected Experience Blocks..."

# Disables the underlying analytical pipeline that drives M365 Copilot icons inside Word/Excel/Teams
$OfficeCloudPolicyPath = "HKLM:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy"
if (!(Test-Path $OfficeCloudPolicyPath)) {
    New-Item -Path $OfficeCloudPolicyPath -Force | Out-Null
}
# Disables optional connected experiences machine-wide
New-ItemProperty -Path $OfficeCloudPolicyPath -Name "disconnectedstate" -Value 2 -PropertyType DWORD -Force | Out-Null
