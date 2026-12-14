# Module 01 — Exercises

Do these yourself **before** opening `solutions.ps1`.

---

## Exercise 1 — Properties of a process

Run:

```powershell
Get-Process -Name powershell | Get-Member
```

Write down **one property** you didn't expect. (Hint: think about what
information a process exposes beyond its name and ID.)

---

## Exercise 2 — Cmdlet discovery

Run:

```powershell
Get-Command *-Process
```

How many cmdlets are listed?

---

## Exercise 3 — Help

Run:

```powershell
Get-Help Get-Process -Examples
```

Execute **three** of the examples shown in the help output.

---

## Exercise 4 — Console basics

1. Use **Tab** completion to type `Get-Service` without typing the full word.
2. Use the **↑** arrow to re-run a previous command.
3. Use **Ctrl+C** to stop a command that is still running.

---

## Done?

Compare your answers with [`solutions.ps1`](solutions.ps1).
