# Prek

[Prek](https://prek.j178.dev/){target} is a git hook manager for pre-commit checks.

With `prek` a list of pre-commit checks can be defined that will be executed on the code before it is committed. If the checks fail, the commit is aborted. This ensures that the code being committed follows certain standards, but many programmers also find this limiting.

The hooks configured in `.pre-commit-config.yaml` include the following tools.

- [zizmor](https://docs.zizmor.sh/){target} - Audits GitHub Actions workflows for security issues.
- [yamllint](https://yamllint.readthedocs.io/en/stable/){target} - Checks YAML style.
- [betterleaks](https://github.com/betterleaks/betterleaks){target} - Scans files for secrets.
- [codespell](https://github.com/codespell-project/codespell){target} - Flags common misspellings.
- [arbitre](https://arbitre.jdx.dev/){target} - Lints GitHub Actions workflows.
- [ruff-check](https://docs.astral.sh/ruff/linter/){target} - Lints Python code and applies automatic fixes.
- [ruff-format](https://docs.astral.sh/ruff/formatter/){target} - Formats Python code.
- [ty](https://docs.astral.sh/ty/){target} - Checks Python types across the project.

<!-- prettier-ignore-start -->

!!! info
    To run the checks automatically before each commit, install the Git hook with `uv run --locked prek install`.
<!-- prettier-ignore-end -->

Call `prek` by running:

```bash
uv run --locked prek run --all-files
```

Or (alternatively) use `just`:

```bash
just prek
```

I used to use [pre-commit](https://pre-commit.com){target} before, but switched to `prek` as it seems to be more actively maintained.
