<#
.SYNOPSIS
    Runnable demos for Module 03 — Variables, Data Types, and Operators.

.DESCRIPTION
    Demonstrates the seven core ideas from the lesson:
    1. Variables
    2. Strings — single vs double quotes
    3. Type inference and casting
    4. Arrays
    5. Hashtables
    6. Comparison operators
    7. Automatic and environment variables

.EXAMPLE
    pwsh ./modules/03-variables-and-types/examples.ps1
#>

[CmdletBinding()]
param()

# --- Demo 1: variables ----------------------------------------------------
Write-Host "`n=== Demo 1: variables ===" -ForegroundColor Cyan
$name  = "Alice"
$count = 42
$price = 19.99

Write-Host "name  = $name"
Write-Host "count = $count"
Write-Host "price = $price"

# --- Demo 2: strings — single vs double quotes ----------------------------
Write-Host "`n=== Demo 2: single vs double quotes ===" -ForegroundColor Cyan
$user = "Alice"

Write-Host "Single quotes: 'Hello `$user' -> Hello `$user"
Write-Host "Double quotes: `"Hello `$user`" -> Hello $user"

# --- Demo 3: type inference and casting -----------------------------------
Write-Host "`n=== Demo 3: type inference and casting ===" -ForegroundColor Cyan

$inferred = "42"
Write-Host "`$inferred   = '42'  type: $($inferred.GetType().Name)"

[int]$n = "42"
Write-Host "`[int]`$n    = '42'  type: $($n.GetType().Name)  value: $n"

[string]$s = 123
Write-Host "`[string]`$s = 123   type: $($s.GetType().Name)  value: $s"

# --- Demo 4: arrays -------------------------------------------------------
Write-Host "`n=== Demo 4: arrays ===" -ForegroundColor Cyan
$colors = @("red", "green", "blue")
Write-Host "Full array: $($colors -join ', ')"
Write-Host "First item  : $($colors[0])"
Write-Host "Count       : $($colors.Count)"

$colors += "yellow"
Write-Host "After append: $($colors -join ', ')"

# --- Demo 5: hashtables ---------------------------------------------------
Write-Host "`n=== Demo 5: hashtables ===" -ForegroundColor Cyan
$user = @{
    Name = "Alice"
    Dept = "IT"
    Role = "Admin"
}

Write-Host "`$user['Name'] = $($user['Name'])"
Write-Host "`$user.Dept    = $($user.Dept)"
Write-Host "All keys      : $($user.Keys -join ', ')"

# --- Demo 6: comparison operators -----------------------------------------
Write-Host "`n=== Demo 6: comparison operators ===" -ForegroundColor Cyan

Write-Host "5 -eq 5           -> $(5 -eq 5)"
Write-Host "5 -ne 3           -> $(5 -ne 3)"
Write-Host "10 -gt 5          -> $(10 -gt 5)"
Write-Host "'abc' -like 'a*'  -> $('abc' -like 'a*')"
Write-Host "'abc' -match '^a' -> $('abc' -match '^a')"

Write-Host "`nFiltering an array with -gt:`n"
$numbers = @(1, 5, 10, 15, 20)
$big = $numbers | Where-Object { $_ -gt 10 }
Write-Host "Numbers > 10: $($big -join ', ')"

# --- Demo 7: automatic and environment variables --------------------------
Write-Host "`n=== Demo 7: automatic and environment variables ===" -ForegroundColor Cyan
Write-Host "PowerShell version : $($PSVersionTable.PSVersion)"
Write-Host "Current user       : $env:USERNAME"
Write-Host "Temp directory     : $env:TEMP"
Write-Host "`$Error count       : $($Error.Count) (cleared at session start)"
Write-Host "`$null              : '$null' (always the null value)"
