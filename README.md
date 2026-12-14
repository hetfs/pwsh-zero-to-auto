<div align="center">

# pwsh-zero-to-auto

**PowerShell 7 from zero to a deployable automation script.**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![PowerShell 7+](https://img.shields.io/badge/PowerShell-7%2B-blue.svg)](https://github.com/PowerShell/PowerShell)

A hands-on, 10-module course that takes you from "what is PowerShell"
to a working System Health Report automation script.

</div>

---

## Who this is for

- Windows system administrators
- IT support / help desk technicians
- DevOps / cloud engineers
- Developers in the Windows / .NET ecosystem

No prior PowerShell experience required. Basic Windows familiarity assumed.

See [`docs/who-is-this-for.md`](docs/who-is-this-for.md) for the full
audience breakdown and recommended starting points.

## Course structure

| Module | Topic | Status |
|---|---|---|
| 00 | Setup | ⬜ |
| 01 | What PowerShell Is | ⬜ |
| 02 | Cmdlets & Help | ⬜ |
| 03 | Variables & Types | ⬜ |
| 04 | Pipeline | ⬜ |
| 05 | Control Flow | ⬜ |
| 06 | Functions & Modules | ⬜ |
| 07 | Files & Registry | ⬜ |
| 08 | Error Handling | ⬜ |
| 09 | Remoting | ⬜ |
| 10 | Best Practices + Capstone | ⬜ |

Full topic breakdown in [`docs/syllabus.md`](docs/syllabus.md).

## How to use this repo

1. Clone it.
2. Set up your editor (see [Editor Setup](#editor-setup)).
3. Follow `modules/00-setup/README.md` to prepare your PowerShell environment.
4. Work through modules in order. Each `README.md` is the lesson;
   `examples.ps1` holds runnable demos; `exercises/` holds your practice.
5. Run exercises yourself **before** opening `solutions.ps1`.

## Editor Setup

While any text editor works, this course is best experienced with a fully
configured editor that provides **auto-complete, formatting, linting, and
debugging** for PowerShell.

### Recommended: Neovim (native-first, minimal, reproducible)

We recommend the [**hetfs/nvim-config**](https://github.com/hetfs/nvim-config)
configuration. It is a native-first, modular Neovim setup built incrementally
around Neovim's built-in capabilities, with dedicated language support for
PowerShell.

**What it gives you for PowerShell:**

- **Language Server (LSP)** auto-complete, go-to-definition, hover docs
- **Formatting** explicit trigger via `:Format` or `<leader>cf`
- **Linting** diagnostics from the PowerShell LSP
- **Debugging** DAP integration with PowerShell adapters
- **Syntax highlighting** via treesitter and language packs
- **Minimal, reproducible dependencies** explicit tool management

**Quick install (Windows):**

```powershell
$repo = 'https://api.github.com/repos/hetfs/nvim-config/contents/scripts/windows?ref=main'
$tempDir = Join-Path $env:TEMP 'nvim-config-windows'
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
$headers = @{ 'User-Agent' = 'nvim-config-bootstrap' }
$files = Invoke-RestMethod -Uri $repo -Headers $headers
foreach ($file in $files) {
    if ($file.type -eq 'file' -and $file.name -like '*.ps1') {
        $destination = Join-Path $tempDir $file.name
        Invoke-WebRequest -Uri $file.download_url -OutFile $destination
    }
}
& (Join-Path $tempDir 'bootstrap.ps1')
