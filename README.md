# GitHub repository template

A starting point for new GitHub repositories, with contribution guidelines, issue and pull request templates, and basic file validation.

## Get started

1. Create a repository from this template using GitHub's **Use this template** button.
2. Follow the [installation walkthrough](docs/installation.md) to personalize the repository and configure branch protection.
3. Replace this README with information about your project.

## What's included

- GitHub issue and pull request templates, code owners and Dependabot settings.
- A GitHub Actions workflow that validates YAML, JSON, Markdown, file formatting, merge conflicts and private keys.
- ShellCheck and CodeQL workflows, active by default and removable if they do not
  apply to your project.
- A minimal Dockerfile and build context exclusions to adapt to your project.
- Shared editor settings, contribution guidelines and a security policy.
- A Code of Conduct and the MIT license.

The template does not include application code or a project-specific test suite. Add the tools, documentation and tests needed by your project.

## Validation

The [validation workflow](.github/workflows/validate.yml) runs each check as a separate step, so a failure shows which check broke. Configure branch protection on `main` so that changes are merged only through pull requests that pass **Validate files** (see the [installation walkthrough](docs/installation.md)).

- YAML is checked with `yamllint` using [.yamllint.yml](.yamllint.yml).
- GitHub Actions workflows are checked with `actionlint`.
- JSON files are checked with `check-json`.
- Trailing whitespace and final newlines are checked on tracked text files.
- Markdown is checked with `markdownlint-cli2` using [.markdownlint.json](.markdownlint.json).
- Links in Markdown files are checked with Lychee.
- Merge-conflict markers, private keys, large files, case conflicts, mixed line endings, shebang scripts and broken symlinks are checked.

The workflow installs [.github/requirements.txt](.github/requirements.txt) for Python-based checks.

The [CodeQL workflow](.github/workflows/codeql.yml) is active by default and analyzes GitHub Actions workflows. Add the languages used by your project to its matrix, or remove the workflow if CodeQL is not needed. The [ShellCheck workflow](.github/workflows/shellcheck.yml) is also active by default and checks the tracked `*.sh` and `*.bash` files.

## Container

The [Dockerfile](Dockerfile) provides a Debian base and working directory only; it does not install or start an application. Adapt its base image, dependencies, files and startup command to your project, and review [.dockerignore](.dockerignore) before adding files to the image.

To build the starting image:

```bash
docker build -t repository-template .
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the development workflow and local checks.

## Security

See [SECURITY.md](SECURITY.md) for vulnerability reporting guidance.

## License

This repository uses the MIT License. See [LICENSE](LICENSE).

Review the license when creating a project. Keep or replace it according to the intended licensing policy of that project.

## Code of Conduct

See [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
