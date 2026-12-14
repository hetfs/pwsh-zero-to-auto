<#
.SYNOPSIS
    Reference solutions for Module 02 exercises.

.DESCRIPTION
    Shows the expected approach for each exercise. Run the file to see
    the answers; read the comments to understand why.

.EXAMPLE
    pwsh ./modules/02-cmdlets-and-help/exercises/solutions.ps1
#>

[CmdletBinding()]
param()

# --- Exercise 1: read the help -------------------------------------------
Write-Host "`n=== Exercise 1: read the help ===" -ForegroundColor Cyan
Write-Host "Get-Help New-Item -Examples lists several examples."
Write-Host "Safe picks to run in `$env:TEMP:"
Write-Host "  New-Item -Path `$env:TEMP\test.txt -ItemType File"
Write-Host "  New-Item -Path `$env:TEMP\testdir -ItemType Directory"
Write-Host "  New-Item -Path `$env:TEMP\nested\a\b -ItemType Directory -Force"
Write-Host "`nShowing the examples from help:`n"
Get-Help New-Item -Examples

# --- Exercise 2: find commands by verb -----------------------------------
Write-Host "`n=== Exercise 2: commands that modify services ===" -ForegroundColor Cyan
$serviceCmdlets = Get-Command *-Service
Write-Host "All *-Service cmdlets:`n"
$serviceCmdlets | Format-Table Name, CommandType

$verbs = $serviceCmdlets |
    ForEach-Object { ($_.Name -split '-')[0] } |
    Sort-Object -Unique
Write-Host "Verbs available: $($verbs -join ', ')`n"
Write-Host "To restart a service: Restart-Service"
Write-Host "  Example: Restart-Service -Name Spooler -WhatIf"

# --- Exercise 3: preview with -WhatIf ------------------------------------
Write-Host "`n=== Exercise 3: preview with -WhatIf ===" -ForegroundColor Cyan
$testFile = Join-Path $env:TEMP 'pwsh-test.txt'

Write-Host "Creating test file: $testFile"
Set-Content -Path $testFile -Value "hello"

Write-Host "`nPreviewing deletion with -WhatIf:`n"
Remove-Item -Path $testFile -WhatIf

Write-Host "`nChecking the file still exists after -WhatIf:"
$exists = Test-Path -Path $testFile
Write-Host "  Test-Path returns: $exists"

Write-Host "`nNow deleting for real:"
Remove-Item -Path $testFile
Write-Host "  After real deletion, Test-Path returns: $(Test-Path -Path $testFile)"

# --- Exercise 4: discovery by module -------------------------------------
Write-Host "`n=== Exercise 4: discovery by module ===" -ForegroundColor Cyan
Write-Host "Commands exported by Microsoft.PowerShell.Management:`n"
Get-Command -Module Microsoft.PowerShell.Management |
    Format-Table Name, CommandType
