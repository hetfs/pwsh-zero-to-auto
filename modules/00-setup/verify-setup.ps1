<#
.SYNOPSIS
    Verifies the learner's environment is ready for the course.

.DESCRIPTION
    Checks PowerShell version, Git, and an editor (Neovim or VS Code).
    Prints a checklist with pass/fail per item.

.EXAMPLE
    pwsh ./modules/00-setup/verify-setup.ps1
#>

[CmdletBinding()]
param()

Write-Host "PowerShell Course — Environment Check" -ForegroundColor Cyan
Write-Host ("-" * 40)

# 1. PowerShell version
$psVersion = $PSVersionTable.PSVersion
if ($psVersion.Major -ge 7) {
    Write-Host "✅ PowerShell $psVersion (7+ required)" -ForegroundColor Green
} else {
    Write-Host "❌ PowerShell $psVersion — version 7+ required (run 'pwsh')" -ForegroundColor Red
}

# 2. Git
try {
    $gitVersion = (git --version) -replace 'git version ', ''
    Write-Host "✅ Git $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git not found on PATH" -ForegroundColor Red
}

# 3. Editor detection — Neovim or VS Code
$editorFound = $false

try {
    $nvimVersion = (nvim --version | Select-Object -First 1)
    Write-Host "✅ Neovim detected — $nvimVersion" -ForegroundColor Green
    $editorFound = $true
} catch {
    # nvim not on PATH — not an error, try VS Code
}

if (-not $editorFound) {
    try {
        $codeVersion = (code --version | Select-Object -First 1)
        Write-Host "✅ VS Code detected — $codeVersion" -ForegroundColor Green
        $editorFound = $true
    } catch {
        # VS Code not on PATH either
    }
}

if (-not $editorFound) {
    Write-Host "⚠️  No editor detected on PATH (nvim or VS Code) — install one" -ForegroundColor Yellow
}

# 4. PowerShell tooling — check for pwsh on PATH
try {
    $pwshPath = (Get-Command pwsh -ErrorAction Stop).Source
    Write-Host "✅ PowerShell tooling detected — $pwshPath" -ForegroundColor Green
} catch {
    Write-Host "⚠️  'pwsh' not found on PATH — PowerShell 7 may not be installed" -ForegroundColor Yellow
}

Write-Host ("-" * 40)
Write-Host "If every line is ✅ (⚠️ is acceptable for optional items), you're ready for Module 01."
