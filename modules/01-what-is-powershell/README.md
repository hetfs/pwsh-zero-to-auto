# Module 01 — What PowerShell Is and Why It Matters

**Goal:** Build the mental model before touching syntax.
**Time:** ~2 hours

## Learning objectives

- Explain what PowerShell is
- Distinguish object pipelines from text pipelines
- Launch and navigate the console
- Use basic help commands

---

## 1. What is PowerShell?

PowerShell is three things at once:

- A **shell** — an interactive command-line environment
- A **scripting language** — write `.ps1` files to automate tasks
- An **automation framework** — built on .NET, runs on Windows, Linux, macOS (v7+)

## 2. Objects, not text

Traditional shells (cmd, Bash) pass **text** between commands.
PowerShell passes **objects** — real data with properties and methods.

```powershell
Get-Process -Name powershell | Get-Member
```

Look at the output: `Name`, `Id`, `CPU`, `WorkingSet` are **properties**,
not text columns. That's the whole point — you can sort by `CPU`, filter on
`WorkingSet`, and call methods on the object, instead of parsing strings.

## 3. Cmdlet naming: Verb-Noun

```powershell
Get-Command *-Process
```

Every cmdlet follows `Verb-Noun`: `Get-Process`, `Stop-Process`,
`New-Item`, `Set-Content`.

## 4. Help — your first reflex

```powershell
Get-Help Get-Process
Get-Help Get-Process -Examples
Get-Command *-Service
```

## 5. Console basics

- **Tab** — autocomplete commands and paths
- **↑ / ↓** — command history
- **Ctrl+C** — stop a running command
- **cls** — clear the screen

---

## Hands-on

- **Runnable demos:** [`examples.ps1`](examples.ps1)
- **Exercises:** [`exercises/README.md`](exercises/README.md)
- **Reference answers:** [`exercises/solutions.ps1`](exercises/solutions.ps1)

Run the demos:

```powershell
pwsh ./modules/01-what-is-powershell/examples.ps1
```

Then do the exercises yourself **before** opening the solutions.
