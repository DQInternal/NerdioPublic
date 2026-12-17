#description: Short description
#execution mode: example - Individual
#tags: Nerdio, Kaseya, whatever else

<#
Notes:
Important things to know like how to format the $SecureVars values
#>

##### Required Variables #####

# Set up configuration
$storageAccount=$SecureVars.FSLStorageAcct
$storageAccountDomain=$SecureVars.FSLStorAcctDom
$user="localhost\$($storageAccount)"
$fileserver="$storageAccount.$storageAccountDomain"
$secret=$SecureVars.FSLSecret

# Create the local credentials for the storage account
cmdkey.exe /add:$($fileServer) /user:$($user) /pass:$($secret)

# Check if the key exists
if (-not(Test-Path "HKLM:\Software\Policies\Microsoft\AzureADAccount")) {
    # Create the key if it doesn't exist
    New-Item -Path "HKLM:\Software\Policies\Microsoft\AzureADAccount" -Force
}

# Add or modify the property
New-ItemProperty -Path "HKLM:\Software\Policies\Microsoft\AzureADAccount" -Name "LoadCredKeyFromProfile" -Value 1 -Type DWord -Force

# Disable Credential Guard to allow retaining of the configuration on subsequent reboots
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -Value 0 -force