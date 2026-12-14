<#
.SYNOPSIS
    Runnable demos for Module 01 — What PowerShell Is.

.DESCRIPTION
    Demonstrates the four core ideas from the lesson:
    1. Objects, not text
    2. Cmdlet naming (Verb-Noun)
    3. Help
    4. Console basics

.EXAMPLE
    pwsh ./modules/01-what-is-powershell/examples.ps1
#>

[CmdletBinding()]
param()

# --- Demo 1: objects, not text -------------------------------------------
Write-Host "`n=== Demo 1: objects, not text ===" -ForegroundColor Cyan
Write-Host "The same process returned by Get-Process is a rich object.`n"
Get-Process -Name powershell -ErrorAction SilentlyContinue |
    Get-Member |
    Select-Object -First 10 |
    Format-Table Name, MemberType

# --- Demo 2: cmdlet naming (Verb-Noun) -----------------------------------
Write-Host "`n=== Demo 2: cmdlet naming — Verb-Noun ===" -ForegroundColor Cyan
Write-Host "All cmdlets that operate on processes:`n"
Get-Command *-Process |
    Select-Object -First 10 |
    Format-Table Name, CommandType

# --- Demo 3: help ---------------------------------------------------------
Write-Host "`n=== Demo 3: help ===" -ForegroundColor Cyan
Write-Host "Get-Help is your first reflex. Try:"
Write-Host "  Get-Help Get-Process"
Write-Host "  Get-Help Get-Process -Examples"
Write-Host "  Get-Command *-Service"
Write-Host "`nExample output (first example of Get-Process):`n"
Get-Help Get-Process -Examples | Out-String -Width 120 |
    Select-Object -First 1

# --- Demo 4: console basics ----------------------------------------------
Write-Host "`n=== Demo 4: console basics ===" -ForegroundColor Cyan
Write-Host "Interactive tips — try these in the terminal:"
Write-Host "  Tab        autocomplete commands and paths"
Write-Host "  Up arrow   recall previous commands"
Write-Host "  Ctrl+C     stop a running command"
Write-Host "  cls        clear the screen"
Write-Host "`nCurrent PowerShell version: $($PSVersionTable.PSVersion)"
