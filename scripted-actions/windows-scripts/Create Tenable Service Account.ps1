#description: Short description
#execution mode: example - Individual
#tags: Nerdio, Kaseya, whatever else

<#
Notes:
Important things to know like how to format the $SecureVars values
#>

##### Required Variables #####

New-LocalUser $SecureVars.TenableSvcUser -Password (ConvertTo-SecureString $SecureVars.TenableSvcPass -AsPlainText -Force) -FullName "Tenable" -Description "Service account for Tenable" -PasswordNeverExpires

Add-LocalGroupMember -Group "Administrators" -Member $SecureVars.TenableSvcUser