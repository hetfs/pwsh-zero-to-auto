# Module 03 — Exercises

Do these yourself **before** opening `solutions.ps1`.

---

## Exercise 1 — Build a user hashtable

Create a hashtable representing a user with these keys:

- `Name`
- `Dept`
- `Role`

Then print each value using **both** access styles:

```powershell
$user["Name"]
$user.Name
```

---

## Exercise 2 — Filter an array

Create an array of 5 numbers. Use `Where-Object` to keep only numbers
greater than 10.

```powershell
$numbers = @(4, 12, 7, 20, 15)
$numbers | Where-Object { $_ -gt 10 }
```

---

## Exercise 3 — Environment variables

List every environment variable whose name contains `TEMP`.

```powershell
Get-ChildItem env: | Where-Object { $_.Name -like "*TEMP*" }
```

---

## Exercise 4 — String interpolation

Create a variable `$user = "Alice"` and print:

- `Hello $user` using **double** quotes (should show `Hello Alice`)
- `Hello $user` using **single** quotes (should show literally `Hello $user`)

Explain the difference in one sentence.

---

## Done?

Compare your answers with [`solutions.ps1`](solutions.ps1).
