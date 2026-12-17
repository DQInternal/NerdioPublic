#description: Short description
#execution mode: example - Individual
#tags: Nerdio, Kaseya, whatever else

<#
Notes:
Important things to know like how to format the $SecureVars values
#>

##### Required Variables #####

Add-LocalGroupMember -Group "FSLogix ODFC Exclude List" -Member $SecureVars.LocalAdminBypassUser
Add-LocalGroupMember -Group "FSLogix Profile Exclude List" -Member $SecureVars.LocalAdminBypassUser