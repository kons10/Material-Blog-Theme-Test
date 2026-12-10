# Material Blog Theme Test

A template for validating [material-blog-theme](https://github.com/ams-www/material-blog-theme) with a standalone Hugo site.

## Requirements

- Git
- Hugo Extended (the version required by the theme)
- GitHub CLI (`gh`) — only when creating the repository

## What is tested

- Home page
- Post pages
- description / canonical / robots
- Open Graph / Twitter Card
- JSON-LD
- Alternative output formats such as RSS (depends on the theme's configuration)

The content of the test site is intentionally minimal. Add cases to `content/` or `hugo.toml` as needed.
