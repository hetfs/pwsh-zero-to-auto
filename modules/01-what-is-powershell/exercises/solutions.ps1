<#
.SYNOPSIS
    Reference solutions for Module 01 exercises.

.DESCRIPTION
    Shows the expected approach for each exercise. Run the file to see
    the answers; read the comments to understand why.

.EXAMPLE
    pwsh ./modules/01-what-is-powershell/exercises/solutions.ps1
#>

[CmdletBinding()]
param()

# --- Exercise 1: properties of a process ---------------------------------
Write-Host "`n=== Exercise 1: properties of a process ===" -ForegroundColor Cyan
Write-Host "Any of these are valid 'unexpected' properties:"
Write-Host "  - WorkingSet64     (memory in bytes)"
Write-Host "  - StartTime        (when the process launched)"
Write-Host "  - MainWindowTitle  (title of its main window)"
Write-Host "  - Handles          (OS handle count)"
Write-Host "  - Threads          (thread objects the process owns)"
Write-Host "`nFull property list (first 15):`n"
Get-Process -Name powershell -ErrorAction SilentlyContinue |
    Get-Member -MemberType Property |
    Select-Object -First 15 |
    Format-Table Name, MemberType

# --- Exercise 2: cmdlet count --------------------------------------------
Write-Host "`n=== Exercise 2: cmdlet discovery ===" -ForegroundColor Cyan
$processCmdlets = Get-Command *-Process
Write-Host "Number of *-Process cmdlets: $($processCmdlets.Count)"
Write-Host "`nNames:`n"
$processCmdlets | Format-Table Name, CommandType

# --- Exercise 3: help examples -------------------------------------------
Write-Host "`n=== Exercise 3: help examples ===" -ForegroundColor Cyan
Write-Host "The examples from Get-Help Get-Process -Examples are shown below."
Write-Host "Pick any three and run them in your terminal:`n"
Get-Help Get-Process -Examples

# --- Exercise 4: console basics ------------------------------------------
Write-Host "`n=== Exercise 4: console basics ===" -ForegroundColor Cyan
Write-Host "These are interactive — try them in your terminal:"
Write-Host "  - Tab        autocomplete: type 'Get-Serv' then Tab"
Write-Host "  - Up arrow   re-run a previous command"
Write-Host "  - Ctrl+C     stop a running command"
Write-Host "`nNo output to print here — the skill is in your hands."
