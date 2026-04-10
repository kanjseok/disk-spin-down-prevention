# Claude Code Rules

## Section 0 — Top Priority Principles
A set of lightweight scripts for Windows and macOS that prevent USB-attached HDD enclosures from spinning down.
Primary languages: Windows Batch (`.bat`), Bash/Shell (`.sh`).
Absolute constraint: Ensure compatibility with standard OS terminal environments.

## Section 1 — Repository Structure
```text
.
├── .github/                            # GitHub templates
├── prevent-spin-down-for-macos.sh      # macOS script
├── prevent-spin-down-for-windows.bat   # Windows script
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── SECURITY.md
├── .gitattributes
└── .gitignore
```

## Section 2 — Development Rules
- Modifying Windows scripts: Ensure it works seamlessly on Windows 10/11 CMD contexts.
- Modifying macOS scripts: Ensure it relies on standard bash commands available on macOS and test on Bash environments.

## Section 3 — Git Rules

### Allowed Commands
git status
git diff [--cached] [--stat] [file]
git log [--oneline] [-n N]
git add <specific-files>     # Must specify files explicitly
git commit -m "..."
git push                     # Only when explicitly requested

### Prohibited Actions
git add -A              # Full staging prohibited
git add .               # Full staging prohibited
git push --force        # Force push prohibited
git reset --hard        # Hard reset prohibited

- Branch naming: `feature/...`, `fix/...`, `chore/...`
- Commit format: Conventional Commits (`feat(scope): msg`)

## Section 4 — Workflow
- Plan Mode requirements: Enter plan mode for architectural changes or big new features.
- Verification before completion: Ensure logic changes are syntax-checked or functionally tested.

## Section 5 — Task Management
- Plan in `tasks/todo.md` with checkable items.
- Confirm with user before starting.

## Section 6 — Core Principles
- Simplicity first, fix root causes, minimal impact.
