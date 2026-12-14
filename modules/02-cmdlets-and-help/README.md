# Module 02 — Cmdlets, Syntax, and the Help System

**Goal:** Read any cmdlet's syntax and use parameters correctly.
**Time:** ~2.5 hours

## Learning objectives

- Read and construct PowerShell cmdlet syntax correctly
- Use parameters, switches, and positional arguments
- Retrieve detailed help for any cmdlet
- Discover commands by task or noun

---

## 1. Anatomy of a command

```powershell
Get-ChildItem -Path C:\Users -Filter *.txt -Recurse
```

Break it down:

| Part | Value | Role |
|---|---|---|
| Cmdlet | `Get-ChildItem` | The command (Verb-Noun) |
| Parameter | `-Path` | Named input |
| Argument | `C:\Users` | The value for `-Path` |
| Parameter | `-Filter` | Named input |
| Argument | `*.txt` | The value for `-Filter` |
| Switch | `-Recurse` | Boolean flag (on/off, no value) |

## 2. Parameter types

- **Mandatory** — the cmdlet refuses to run without it
- **Optional** — has a default value
- **Positional** — can be given without the parameter name
- **Switch** — a boolean flag; present means `$true`, absent means `$false`

```powershell
# These are equivalent — Path is positional
Get-ChildItem C:\Users
Get-ChildItem -Path C:\Users
```

## 3. Common parameters

Every cmdlet supports these (among others):

| Parameter | Effect |
|---|---|
| `-Verbose` | Show extra detail about what's happening |
| `-WhatIf` | Preview what *would* happen, change nothing |
| `-Confirm` | Prompt before acting |
| `-ErrorAction` | Control how errors are handled |

```powershell
Remove-Item C:\temp\test.txt -WhatIf
```

`-WhatIf` is your safety net — always preview destructive commands first.

## 4. The help system

```powershell
Get-Help New-Item            # summary
Get-Help New-Item -Full      # everything
Get-Help New-Item -Examples  # just examples
Get-Help New-Item -Parameter Path   # one parameter
```

## 5. Discovering commands

```powershell
Get-Command -Verb Get -Noun *Service*
Get-Command -Module Microsoft.PowerShell.Management
Get-Command *-Item
```

When you don't know the cmdlet name, search by verb, noun, or module.

---

## Hands-on

- **Runnable demos:** [`examples.ps1`](examples.ps1)
- **Exercises:** [`exercises/README.md`](exercises/README.md)
- **Reference answers:** [`exercises/solutions.ps1`](exercises/solutions.ps1)

```powershell
pwsh ./modules/02-cmdlets-and-help/examples.ps1
```

Do the exercises yourself **before** opening the solutions.
