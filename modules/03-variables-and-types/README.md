# Module 03 — Variables, Data Types, and Operators

**Goal:** Store and manipulate data in PowerShell.
**Time:** ~3 hours

## Learning objectives

- Create and use variables to store data
- Work with core data types: strings, integers, arrays, hashtables
- Apply arithmetic, comparison, and logical operators
- Use built-in variables and environment variables

---

## 1. Variables

Variables in PowerShell start with `$`:

```powershell
$name = "Alice"
$count = 42
$price = 19.99
```

Unlike Bash, **no spaces around `=`** is not required — but keep it clean.

## 2. Strings — single vs double quotes

```powershell
$user = "Alice"
'Hello $user'    # literal: Hello $user
"Hello $user"    # interpolated: Hello Alice
```

Use **single quotes** when you want literal text, **double quotes** when
you want variables expanded.

## 3. Type inference and casting

PowerShell infers types, but you can be explicit:

```powershell
[int]$n = "42"          # converts the string to Int32
$n.GetType().Name       # Int32

[string]$s = 123        # converts to string
```

## 4. Arrays

```powershell
$colors = @("red", "green", "blue")
$colors[0]              # red
$colors.Count           # 3
$colors += "yellow"     # append
```

## 5. Hashtables — key/value pairs

```powershell
$user = @{
    Name = "Alice"
    Dept = "IT"
    Role = "Admin"
}

$user["Name"]           # Alice
$user.Dept              # IT
```

Hashtables are perfect for structured data — configurations, user records,
lookup tables.

## 6. Comparison operators

| Operator | Meaning | Example |
|---|---|---|
| `-eq` | equals | `5 -eq 5` → `True` |
| `-ne` | not equals | `5 -ne 3` → `True` |
| `-gt` / `-lt` | greater / less | `10 -gt 5` → `True` |
| `-like` | wildcard match | `"abc" -like "a*"` → `True` |
| `-match` | regex match | `"abc" -match "^a"` → `True` |

> **Important:** `=` assigns, `-eq` compares. Never write
> `if ($x = 5)` — that assigns 5 and always evaluates truthy.

## 7. Automatic and environment variables

```powershell
$PSVersionTable         # PowerShell version info
$Error                  # array of recent errors
$null                   # the null value

$env:PATH               # Windows/Linux PATH
$env:USERNAME           # current user
$env:TEMP               # temp directory
```

---

## Hands-on

- **Runnable demos:** [`examples.ps1`](examples.ps1)
- **Exercises:** [`exercises/README.md`](exercises/README.md)
- **Reference answers:** [`exercises/solutions.ps1`](exercises/solutions.ps1)

```powershell
pwsh ./modules/03-variables-and-types/examples.ps1
```

Do the exercises yourself **before** opening the solutions.
