<#
.SYNOPSIS
    Reference solutions for Module 03 exercises.

.DESCRIPTION
    Shows the expected approach for each exercise. Run the file to see
    the answers; read the comments to understand why.

.EXAMPLE
    pwsh ./modules/03-variables-and-types/exercises/solutions.ps1
#>

[CmdletBinding()]
param()

# --- Exercise 1: build a user hashtable ----------------------------------
Write-Host "`n=== Exercise 1: user hashtable ===" -ForegroundColor Cyan
$user = @{
    Name = "Alice"
    Dept = "IT"
    Role = "Admin"
}

Write-Host "Bracket access  : `$user['Name'] = $($user['Name'])"
Write-Host "Dot access      : `$user.Dept   = $($user.Dept)"
Write-Host "Dot access      : `$user.Role   = $($user.Role)"

# --- Exercise 2: filter an array -----------------------------------------
Write-Host "`n=== Exercise 2: filter an array ===" -ForegroundColor Cyan
$numbers = @(4, 12, 7, 20, 15)
$big = $numbers | Where-Object { $_ -gt 10 }
Write-Host "Original : $($numbers -join ', ')"
Write-Host "> 10     : $($big -join ', ')"

# --- Exercise 3: environment variables -----------------------------------
Write-Host "`n=== Exercise 3: environment variables containing TEMP ===" -ForegroundColor Cyan
Get-ChildItem env: |
    Where-Object { $_.Name -like "*TEMP*" } |
    Format-Table Name, Value

# --- Exercise 4: string interpolation ------------------------------------
Write-Host "`n=== Exercise 4: string interpolation ===" -ForegroundColor Cyan
$user = "Alice"

Write-Host "Double quotes : `"Hello `$user`" -> Hello $user"
Write-Host "Single quotes : 'Hello `$user' -> Hello `$user"

Write-Host "`nWhy: double quotes expand variables (interpolation);"
Write-Host "single quotes treat everything literally."
