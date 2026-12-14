# Module 00 — Setup

**Time:** ~30 minutes
**Goal:** A working PowerShell 7 environment and a configured editor.

## What you'll do

1. Install PowerShell 7
2. Install and configure your editor
3. Verify everything works

---

## 1. Install PowerShell 7

### Windows

```powershell
winget install Microsoft.PowerShell
```

### macOS

```bash
brew install --cask powershell
```

### Linux (Ubuntu/Debian)

```bash
sudo apt update && sudo apt install -y powershell
```

### Verify

Open PowerShell 7 (`pwsh`) and run:

```powershell
$PSVersionTable
```

You should see `PSVersion 7.x.x`. If you only see 5.1, you launched
Windows PowerShell — open `pwsh` instead.

---

## 2. Install and configure your editor

See the **Editor Setup** section in the [root README](../../README.md#editor-setup).

Two supported options:

- **Neovim** via [hetfs/nvim-config](https://github.com/hetfs/nvim-config) (recommended)
- **VS Code** + the PowerShell extension

Both provide auto-complete, formatting, linting, and debugging.

---

## 3. Verify your environment

From the repo root, run the verification script:

```powershell
pwsh ./modules/00-setup/verify-setup.ps1
```

Expected output — each line should be ✅ (⚠️ for optional items):

```
PowerShell Course — Environment Check
----------------------------------------
✅ PowerShell 7.x.x (7+ required)
✅ Git 2.x.x
✅ Editor detected (nvim or VS Code)
✅ PowerShell tooling detected
----------------------------------------
```

If anything shows ❌, fix that item before continuing.

---

## Done?

You're ready for **Module 01 — What PowerShell Is**.
