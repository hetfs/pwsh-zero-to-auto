# Contributing

Thanks for your interest in improving **pwsh-zero-to-auto**.

## Before you start

- Read `README.md` and `docs/syllabus.md` to understand the course.
- Check open issues to avoid duplicate work.
- For large changes, open an issue first to discuss the approach.

## Repository conventions

### Module file pattern

Every module folder under `modules/` follows the same structure:

Keep this pattern when adding or editing a module.

### Naming

- Module folders: `NN-kebab-case` (e.g., `02-cmdlets-and-help`)
- PowerShell files: `PascalCase.ps1` for scripts, `kebab-case` only for
  the fixed names above (`examples.ps1`, `solutions.ps1`)
- Functions: `Verb-Noun` (approved PowerShell verbs — check with `Get-Verb`)

### Code style

- 4-space indentation for `.ps1` (enforced by `.editorconfig`)
- Comment-based help (`.SYNOPSIS`, `.DESCRIPTION`, `.EXAMPLE`) on all scripts
- Use `[CmdletBinding()]` and `param()` blocks
- Validate parameters where sensible (`[Parameter(Mandatory)]`, `[ValidateSet()]`)
- Avoid `Invoke-Expression` on untrusted input

## Commit conventions

Use conventional prefixes:

| Prefix | Use for |
|---|---|
| `feat` | New module or lesson content |
| `docs` | Documentation-only changes |
| `fix` | Corrections to existing content |
| `chore` | Repo maintenance (config, scripts) |

Examples:

