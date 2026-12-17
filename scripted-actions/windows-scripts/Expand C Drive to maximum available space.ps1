<#
.SYNOPSIS
    This script automatically expands C:\ drive to avaialble space

.DESCRIPTION
    This script came from (https://stackoverflow.com/questions/44372378/how-to-extending-c-drive-volume-with-free-space-by-using-powershell-script)
    

.EXECUTION MODE NMM
    Individual

.TAGS
    Nerdio, OS, AVD
#>

$size = Get-PartitionSupportedSize -DriveLetter C
Resize-Partition -DriveLetter C -Size $size.SizeMax