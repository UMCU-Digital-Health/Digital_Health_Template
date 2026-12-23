# {{cookiecutter.project_name}}

[![Unit test](https://github.com/{{cookiecutter.github_org}}/{{cookiecutter.repo_name}}/actions/workflows/unit_test.yml/badge.svg)](https://github.com/{{cookiecutter.github_org}}/{{cookiecutter.repo_name}}/actions/workflows/unit_test.yml)
[![Linting](https://github.com/{{cookiecutter.github_org}}/{{cookiecutter.repo_name}}/actions/workflows/linting.yml/badge.svg)](https://github.com/{{cookiecutter.github_org}}/{{cookiecutter.repo_name}}/actions/workflows/linting.yml)
![Python](https://img.shields.io/badge/python-3.12%2B-blue)
[![uv](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/uv/main/assets/badge/v0.json)](https://github.com/astral-sh/uv)
[![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)

{{cookiecutter.project_short_description}}

- **Author:** {{cookiecutter.full_name}} ({{cookiecutter.email}})
- **Version:** see [`pyproject.toml`](pyproject.toml) and the [changelog](CHANGELOG.md)

## Applications

<!-- Keep this list up to date: every CLI command, app or API in this project. -->

| Name | Type | Entrypoint | Description |
| ---- | ---- | ---------- | ----------- |
| `{{cookiecutter.package_name}}` | CLI | `{{cookiecutter.package_name}}.main:main` | Example command |
| App | Dash/FastAPI | `{{cookiecutter.package_name}}.app:app` | Deployed to Posit Connect |

## Project structure

```
├── config/              # Configuration files (no secrets)
├── data/
│   ├── raw/             # Original input data, not in git
│   └── processed/       # Processed data, not in git
├── docs/                # Model card, dataset card and technical documentation
├── notebooks/           # Exploratory notebooks (outputs are stripped on commit)
├── output/              # Generated models and visualisations
├── src/{{cookiecutter.package_name}}/
│   ├── main.py          # CLI entrypoint
│   └── app.py           # Dash/FastAPI app, deploy target
├── tests/               # Unit tests (pytest)
├── .env.example         # Template for the local .env file
├── AGENTS.md            # Instructions for AI coding agents
├── CHANGELOG.md
└── deploy.sh            # Deployment script for Posit Connect
```

## Installation

Install the package and its dependencies with [uv](https://docs.astral.sh/uv/):

```bash
uv sync
```

This also installs `nbstripout`, which strips notebook output before
committing. Check that the git filter is active with:

```bash
uv run nbstripout --status
```

If it is not installed, run `uv run nbstripout --install`.

## Usage

Run the command line interface:

```bash
uv run {{cookiecutter.package_name}}
```

## Development

Before opening a pull request, run the linter, formatter, type checker and tests:

```bash
uv run ruff check .
uv run ruff format .
uv run ty check
uv run pytest
```

Add your changes under `[Unreleased]` in the [changelog](CHANGELOG.md).

## Deployment

The app is deployed to [Posit Connect](https://rsc.ds.umcutrecht.nl/). Define
a module-level `app` object in `src/{{cookiecutter.package_name}}/app.py`; this
is the entrypoint used for deployment. `deploy.sh` assumes a Dash app, replace
`dash` by `fastapi` or `flask` when needed.

For the first deployment, run `uv run rsconnect deploy dash --entrypoint {{cookiecutter.package_name}}.app:app --server https://rsc.ds.umcutrecht.nl/ --api-key YOUR_API_KEY .`, replacing `YOUR_API_KEY` and the framework as needed. Copy the app's GUID from its Info pane in Posit Connect into `APP_ID` in `.env`.

For subsequent deployments, use the deployment script, which expects `API_KEY`,
`APP_ID` and `APP_NAME` in `.env` (see `.env.example`):

```bash
source .env
source deploy.sh
```

## Documentation

- [Model card](docs/model_card.md): information about the model
- [Dataset card](docs/dataset_card.md): information about the dataset
- `docs/technical_documentation/`: QMS documentation
- [Changelog](CHANGELOG.md): notable changes per version
