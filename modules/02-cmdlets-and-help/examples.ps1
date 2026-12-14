<#
.SYNOPSIS
    Runnable demos for Module 02 — Cmdlets, Syntax, and the Help System.

.DESCRIPTION
    Demonstrates the five core ideas from the lesson:
    1. Anatomy of a command
    2. Parameter types (mandatory, optional, positional, switch)
    3. Common parameters (-Verbose, -WhatIf, -ErrorAction)
    4. The help system
    5. Discovering commands

.EXAMPLE
    pwsh ./modules/02-cmdlets-and-help/examples.ps1
#>

[CmdletBinding()]
param()

# --- Demo 1: anatomy of a command ----------------------------------------
Write-Host "`n=== Demo 1: anatomy of a command ===" -ForegroundColor Cyan
Write-Host "Command: Get-ChildItem -Path `$env:TEMP -Filter *.log -Recurse`n"
Write-Host "Cmdlet     : Get-ChildItem"
Write-Host "Parameter  : -Path     Argument: `$env:TEMP"
Write-Host "Parameter  : -Filter   Argument: *.log"
Write-Host "Switch     : -Recurse  (boolean flag, no value)"
Write-Host "`nActually running it (first 5 results):`n"
Get-ChildItem -Path $env:TEMP -Filter *.log -Recurse -ErrorAction SilentlyContinue |
    Select-Object -First 5 |
    Format-Table Name, Length, LastWriteTime

# --- Demo 2: parameter types ---------------------------------------------
Write-Host "`n=== Demo 2: positional vs named parameters ===" -ForegroundColor Cyan
Write-Host "These two calls are equivalent:`n"
Write-Host "  Get-ChildItem C:\Windows"
Write-Host "  Get-ChildItem -Path C:\Windows"
Write-Host "`nShowing the first 3 items in C:\Windows:`n"
Get-ChildItem C:\Windows -ErrorAction SilentlyContinue |
    Select-Object -First 3 |
    Format-Table Name, Mode

# --- Demo 3: common parameters -------------------------------------------
Write-Host "`n=== Demo 3: common parameters ===" -ForegroundColor Cyan
Write-Host "--- -WhatIf previews a destructive action without doing it ---`n"
Remove-Item "$env:TEMP\does-not-exist-demo.txt" -WhatIf

Write-Host "`n--- -ErrorAction controls error behavior ---`n"
Write-Host "SilentlyContinue (no red text):"
Get-Item "C:\does-not-exist-file.txt" -ErrorAction SilentlyContinue
Write-Host "SilentlyContinue finished — no error shown above."
Write-Host "`nStop (forces a terminating error you can catch):"
try {
    Get-Item "C:\does-not-exist-file.txt" -ErrorAction Stop
} catch {
    Write-Host "Caught: $($_.Exception.Message)" -ForegroundColor Yellow
}

# --- Demo 4: the help system ---------------------------------------------
Write-Host "`n=== Demo 4: the help system ===" -ForegroundColor Cyan
Write-Host "Try these commands yourself:`n"
Write-Host "  Get-Help New-Item"
Write-Host "  Get-Help New-Item -Full"
Write-Host "  Get-Help New-Item -Examples"
Write-Host "  Get-Help New-Item -Parameter Path"
Write-Host "`nExample output — Get-Help New-Item (summary, first lines):`n"
Get-Help New-Item | Out-String -Width 120 | Select-Object -First 1

# --- Demo 5: discovering commands ----------------------------------------
Write-Host "`n=== Demo 5: discovering commands ===" -ForegroundColor Cyan
Write-Host "Search by verb + noun:`n"
Get-Command -Verb Get -Noun *Service* | Format-Table Name, CommandType

Write-Host "Search by module:`n"
Get-Command -Module Microsoft.PowerShell.Management |
    Select-Object -First 10 |
    Format-Table Name, CommandType
