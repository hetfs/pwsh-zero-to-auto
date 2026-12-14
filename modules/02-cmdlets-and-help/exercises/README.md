# Module 02 — Exercises

Do these yourself **before** opening `solutions.ps1`.

---

## Exercise 1 — Read the help

Run:

```powershell
Get-Help New-Item -Examples
```

Pick **three** examples and run each one in a safe location (e.g., `$env:TEMP`).

---

## Exercise 2 — Find commands by verb

Find all cmdlets that **modify** services:

```powershell
Get-Command *-Service
```

List the verbs you see. Which one would you use to **restart** a service?

---

## Exercise 3 — Preview with -WhatIf

1. Create a test file first:

   ```powershell
   Set-Content "$env:TEMP\pwsh-test.txt" "hello"
   ```

2. Preview its deletion:

   ```powershell
   Remove-Item "$env:TEMP\pwsh-test.txt" -WhatIf
   ```

3. Confirm the file still exists (`Test-Path`). Then delete it for real.

---

## Exercise 4 — Discovery by module

List the commands exported by the `Microsoft.PowerShell.Management` module:

```powershell
Get-Command -Module Microsoft.PowerShell.Management
```

Name three commands you didn't know existed.

---

## Done?

Compare your answers with [`solutions.ps1`](solutions.ps1).
