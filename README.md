# Material Blog Theme Test

A template for validating [material-blog-theme](https://github.com/ams-www/material-blog-theme) with a standalone Hugo site.

## Requirements

- Git
- Hugo Extended (the version required by the theme)
- GitHub CLI (`gh`) — only when creating the repository

## Setup

```sh
chmod +x scripts/*.sh
./scripts/create-repo.sh
```

This script creates `kons10/material-blog-theme-test` as **Public** and pushes the current directory to `origin`. Log in with the GitHub CLI beforehand using `gh auth login`.

If you have already created the repository on GitHub, perform the initial push with the usual `git remote add origin ...` / `git push`.

## Validating the theme

```sh
./scripts/test-theme.sh
```

To specify a branch:

```sh
THEME_BRANCH=feature/head-refactor-20261209 ./scripts/test-theme.sh
```

Or:

```sh
./scripts/test-theme.sh feature/head-refactor-20261209
```

The script clones the theme into a temporary directory and runs Hugo with that directory as `themesDir`. It does not clone the theme itself into the working tree, nor does it modify any files of the test site. Build output is also written to a temporary directory and deleted on exit.

## What is tested

- Home page
- Post pages
- description / canonical / robots
- Open Graph / Twitter Card
- JSON-LD
- Alternative output formats such as RSS (depends on the theme's configuration)

The content of the test site is intentionally minimal. Add cases to `content/` or `hugo.toml` as needed.
