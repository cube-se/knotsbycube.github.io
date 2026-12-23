# Knots By Cube

Knots By Cube is a Jekyll-powered personal journal about Shibari and rope. It
shares reflections on learning, safety, connection, and the experiences that
shape one person's journey, alongside event listings, reviews, and community
resources.

## Requirements

- Ruby and Bundler
- Git
- Make and Rake for the convenience commands below

Install the project's Ruby dependencies:

```sh
bundle install
```

## Running and building the site

| Command | What it does |
| --- | --- |
| `make` or `make run` | Starts Jekyll with drafts and live reload enabled, listening on `0.0.0.0`. Set `HOST=127.0.0.1` to listen only on your local machine. |
| `bundle exec jekyll build` | Builds the static site into `_site/`. |
| `make clean` | Removes Jekyll's generated site and build cache. |

## Content tasks

| Command | What it does |
| --- | --- |
| `bundle exec rake` | Lists the available Rake tasks. |
| `bundle exec rake new` | Prompts for a title, then creates a dated post in `_posts/` or a draft in `_drafts/`. |
| `bundle exec rake draft` | Prompts for a title and creates a draft in `_drafts/`. |

New posts and drafts are created with starter front matter and placeholder
content; edit those fields and the body before publishing.

## Other Make tasks

| Command | What it does |
| --- | --- |
| `make log` | Prints the subjects of the 15 most recent Git commits as Markdown list items, removing common `feat:`, `fix:`, and `refactor:` prefixes. |
| `make publish` | Builds the production site and publishes it to the `gh-pages` branch on `origin`. |

`make publish` uses `scripts/publish.sh`. It requires a clean working tree,
the `main` source branch, the configured Git remote, and an existing remote
`gh-pages` branch. It builds with `JEKYLL_ENV=production`, then commits and
pushes the generated site. The remote and branch names can be overridden with
the `REMOTE`, `SOURCE_BRANCH`, and `SITE_BRANCH` environment variables.

## Project structure

- `_posts/` — dated blog posts.
- `_pages/` — standalone pages.
- `_data/` — YAML data used to render events, reviews, resources, and listings.
- `_includes/` and `_layouts/` — reusable page content and Jekyll layouts.
- `assets/` — stylesheets, scripts, fonts, and images.
- `_site/` — generated output; this directory is not tracked by Git.
