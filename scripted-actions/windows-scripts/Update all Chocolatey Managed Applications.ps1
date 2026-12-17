#description: Updates all applications previously installed by Chocolatey
#execution mode: Individual
#tags: Nerdio, Apps install, Chocolatey
<#
This script updates all applications previously installed by Chocolatey
#>

# Install Chocolatey if it isn't already installed
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))

# Perform Chocolatey upgrade
choco upgrade all -y