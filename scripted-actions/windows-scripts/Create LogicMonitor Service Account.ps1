#description: Short description
#execution mode: example - Individual
#tags: Nerdio, Kaseya, whatever else

<#
Notes:
Important things to know like how to format the $SecureVars values
#>

##### Required Variables #####

New-LocalUser $SecureVars.LMServiceAccountUser -Password (ConvertTo-SecureString $SecureVars.LMServiceAccountPass -AsPlainText -Force) -FullName "LogicMonitor" -Description "Service account for LogicMonitor" -PasswordNeverExpires

Add-LocalGroupMember -Group "Administrators" -Member $SecureVars.LMServiceAccountUser