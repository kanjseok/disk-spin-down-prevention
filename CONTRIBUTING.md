# Contributing Guide

> Thank you for your interest in the Disk Spin-Down Prevention Tool!
> Contributions of all kinds are welcome — from fixing bugs to adding new features.

---

## 1. Before You Start

- **Search existing issues** to avoid duplicates.
- For non-trivial changes, **open an issue first** to discuss the direction before investing time in a PR.
- Read the [Code of Conduct](CODE_OF_CONDUCT.md) before participating.

---

## 2. How to Contribute

### Fork & Branch Workflow

```bash
# 1. Fork this repository on GitHub, then clone your fork
git clone https://github.com/<your-username>/disk-spin-down-prevention.git
cd disk-spin-down-prevention

# 2. Create a feature branch from main
git checkout -b feature/your-feature

# 3. Make your changes, then commit
git add <specific-files>
git commit -m "feat(macos): add background execution flag"

# 4. Push and open a Pull Request
git push origin feature/your-feature
```

### Branch Naming

| Prefix | Purpose | Example |
|--------|---------|---------|
| `feature/` | New features | `feature/background-mode` |
| `fix/` | Bug fixes | `fix/windows-path-error` |
| `chore/` | Repo config, CI, docs | `chore/update-readme` |

---

## 3. Commit Message Convention

This repository follows **Conventional Commits** with `feat` and `fix` as main types.

```
<type>(<scope>): <subject>
```

**Scopes**: `windows`, `macos`, `docs`, `repo`

```bash
# Examples
git commit -m "feat(windows): support multiple drives"
git commit -m "fix(macos): permission denied fallback"
git commit -m "chore(repo): update github templates"
```

**Rules**:
- Use imperative mood in the subject (`add`, not `added` or `adds`)
- Keep the subject line under 72 characters
- Do **not** use `git add -A` or `git add .` — stage specific files only

---

## 4. Code Writing Conventions

- **Windows Batch**: Ensure compatibility with Windows 10/11. Avoid requiring external dependencies.
- **macOS Shell**: Ensure to stick to POSIX or macOS-provided Bash utilities. 

---

## 5. Pull Request Guidelines

- Fill out the PR template completely.
- Reference the related issue (e.g., `Closes #12`).
- Keep PRs focused — one topic per PR.

---

## 6. Reporting Issues

Use the GitHub issue templates provided to create bug reports or feature requests.

---

## 7. License

By contributing, you agree that your contributions will be licensed under the project license.
