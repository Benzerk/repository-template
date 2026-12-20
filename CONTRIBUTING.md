# Contributing Guidelines

Thank you for contributing!

## Setup

Follow the [installation walkthrough](docs/installation.md) to create your repository and configure branch protection.

## Development workflow

1. Create an issue describing the proposed change.
2. Create a feature branch.
3. Implement your changes.
4. Run tests and quality checks.
5. Open a Pull Request into `main`. The validation workflow must pass before it can be merged.

The validation workflow checks YAML, JSON, formatting, Markdown, merge conflicts and private keys. ShellCheck and CodeQL run in their own workflows. Add and run project-specific tests as appropriate.

## Branch naming

Use the following conventions:

- `feature/description`
- `fix/description`
- `refactor/description`
- `docs/description`
- `chore/description`

## Commit messages

Follow Conventional Commits:

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation
- `refactor:` Code refactoring
- `test:` Tests
- `chore:` Maintenance
- `ci:` CI/CD changes

Example:

```text
feat: add configuration management
fix: handle missing configuration file
docs: update installation instructions
```

## Pull Requests

- Keep changes focused.
- Provide a clear description.
- Link related issues.
- Ensure all CI checks pass.
- Request a review before merging.
- Merge with **squash merge** only. The squashed commit message is taken from the PR title, so the PR title must follow Conventional Commits (for example `feat: add configuration management`).
