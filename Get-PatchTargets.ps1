#Requires -Version 5.1
#Requires -Modules ActiveDirectory

<#
.SYNOPSIS
Retrieves Windows computers from the Patch-Test OU.

.DESCRIPTION
Queries Active Directory for computers approved for patch auditing.
This script only collects information and does not change endpoints.
#>

[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

try {
$DomainDN = (Get-ADDomain).DistinguishedName
$SearchBase = "OU=Patch-Test,$DomainDN"

Write-Verbose "Searching Active Directory in: $SearchBase"

$Computers = Get-ADComputer `
-SearchBase $SearchBase `
-Filter * `
-Properties DNSHostName, OperatingSystem, Enabled

if (-not $Computers) {
Write-Warning "No computers were found in the Patch-Test OU."
return
}

$Computers |
Select-Object Name, DNSHostName, OperatingSystem, Enabled
}
catch {
Write-Error "Unable to retrieve patch targets: $($_.Exception.Message)"
}