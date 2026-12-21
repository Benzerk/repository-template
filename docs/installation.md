# Installation walkthrough

This guide covers creating a GitHub repository from this template and setting up its local development environment. The shell commands below are for Bash on Linux or macOS.

## 1. Create your repository

1. On the template's GitHub page, select **Use this template**, then **Create a new repository**.
2. Choose the owner, repository name and visibility. Keep **Include all branches** off and select **SHA-256** under **Choose hash algorithm**, then create the repository.
3. Clone the new repository, replacing `OWNER` and `REPOSITORY` with your values:

```bash
git clone https://github.com/OWNER/REPOSITORY.git
cd REPOSITORY
```

You can use the SSH clone URL instead if you have configured GitHub SSH access.

## 2. Personalize the repository

- Replace the template README with your project's description, requirements, installation, usage and test instructions.
- In [CODEOWNERS](../.github/CODEOWNERS), replace the placeholders with people or teams who have the required access to your repository and uncomment the desired rules. No code owners are assigned until you do so.
- In [issue template configuration](../.github/ISSUE_TEMPLATE/config.yml), replace `OWNER/REPOSITORY` with the new repository path. Enable Discussions before keeping its contact link, or remove that link.
- Review [CONTRIBUTING.md](../CONTRIBUTING.md), [SECURITY.md](../SECURITY.md), [CODE_OF_CONDUCT.md](../CODE_OF_CONDUCT.md), and the issue and pull request templates for your project. Replace the placeholder security and conduct contacts with real maintainers or team addresses. Enable private vulnerability reporting before directing users to it.
- Review the included [LICENSE](../LICENSE) and confirm that it is appropriate for your project. Creating a repository from a template copies the license file; it does not select a different license for you.
- Review [Dependabot](../.github/dependabot.yml). It monitors GitHub Actions, the CI Python requirements and Docker by default. Add an ecosystem entry for each project dependency manifest that is actually present, and set its correct `directory`. Common additions include npm, pip, Maven, Gradle, NuGet, Bundler, Composer, Terraform and Cargo. Remove an entry if its corresponding tool is not used.
- Adapt the [Dockerfile](../Dockerfile) and [.dockerignore](../.dockerignore) to your project, or remove them if you do not need a container.
- The validation, ShellCheck and CodeQL workflows are active by default. Keep them, adapt them, or remove them according to the project. Update all branch filters if the default branch is not `main`.
- Add project-specific build, test and deployment workflows. The template checks repository files and workflows only; it does not prove that an application builds or behaves correctly.
- Review repository settings separately on GitHub, including branch protection, Actions permissions and vulnerability reporting. Do not assume settings or secrets from the template repository were copied.

## 3. Protect the main branch

Configure the ruleset in GitHub under **Settings > Rules > Rulesets**. Apply it to the default branch and use the following expected result:

- Require a pull request before merging.
- Require the **Validate files** and **Validate PR title** status checks, plus **ShellCheck** and **CodeQL** if you keep those workflows. A status check appears in the list only after its workflow has run once.
- Require branches to be up to date before merging.
- Include administrators, and disallow force pushes and branch deletion.

Configure the merge method under **Settings > General > Pull Requests**:

- Enable **Allow squash merging** and disable merge commits and rebase merging.
- Set the default commit message for squash merges to **Pull request title**, so the PR title becomes the commit message on `main`.

These settings make a pull request merge impossible when a required check fails or is missing. Without them, workflows report problems but do not prevent merging.

The repository owner's own GitHub configuration is managed through GitOps in
[Benzerk/github-config](https://github.com/benzerk/github-config). When this
template is used for that environment, implement the same policy there instead
of duplicating it in GitHub's interface. Do not maintain two independent
sources of truth.

If the generated repository belongs to another organization or user, configure
the policy in its GitHub settings or in that organization's GitOps repository.

## 4. Verify your repository

Push your changes and open a pull request targeting `main` (or your configured default branch). Confirm that the required workflows run with green checks:

- **Validate files** verifies YAML, GitHub Actions syntax, JSON, Markdown, links, formatting, merge conflicts and private-key patterns.
- **Validate PR title** verifies that the pull request title follows Conventional Commits, because it becomes the commit message on squash merge.
- **Lint Shell scripts** runs when ShellCheck is retained.
- **Analyze actions** runs CodeQL against GitHub Actions and can be extended for supported project languages.
- Project-specific build and test jobs should be added and required separately.

The expected final result is a personalized repository where merges to the default branch require a reviewed pull request with all applicable checks passing.
