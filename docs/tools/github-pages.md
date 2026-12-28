# GitHub Pages

[GitHub Pages](https://docs.github.com/en/pages/){target} is a static site hosting service.

Once the documentation is built (for example with `zensical` from the previous section), the generated static files can be deployed to GitHub Pages.

Make sure that for the repository `Settings > Pages > Source` is set to `GitHub Actions`.

CI builds the documentation on pull requests and pushes to `main` so that build errors surface before release.
The [reusable Python CI workflow](https://github.com/daniel-mizsak/workflows/blob/main/.github/workflows/python-ci.yml){target} uploads the generated site as a GitHub Pages artifact.

When a GitHub release is published, `.github/workflows/cd.yml` runs CI for the release tag.
Once CI passes, the `github-pages-publish` job deploys that release's artifact using `actions/deploy-pages`.
