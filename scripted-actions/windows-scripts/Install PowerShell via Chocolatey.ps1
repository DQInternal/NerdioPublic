#description: Installs PowerShell via Chocolatey Package Manager (https://community.chocolatey.org/packages/pwsh)
#execution mode: Combined
#tags: Nerdio, Apps install, Chocolatey
<#
This script installs Git via Chocolatey
#>

# Install Chocolatey if it isn't already installed
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))

# Install Microsoft VSCode
choco install pwsh -y --force