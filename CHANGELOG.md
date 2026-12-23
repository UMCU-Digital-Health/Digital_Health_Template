# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-08

### Added
- Added `AGENTS.md` with instructions for AI coding agents
- Added `config/` folder and `.env.example`
- Added `ty` type checker to the lint dependency group
- Added CLI entrypoint (`main.py`) via `[project.scripts]`
- Added `github_org` and `repo_name` cookiecutter variables
- Added unit test, linting, Python version and uv badges to the project README

### Changed
- Moved the app placeholder from `run/app.py` to `src/<package_name>/app.py` and updated the deployment entrypoint
- Rewrote the project README with an overview of applications, project structure, development checks and deployment
- `deploy.sh` runs `rsconnect` through `uv run`, so the virtual environment does not need to be activated

### Fixed
- `deploy.sh` can be sourced from both bash and zsh, and no longer closes the terminal when an environment variable is missing
- Code blocks in the README use plain language tags (e.g. `bash` instead of `{bash}`), so GitHub highlights them

## [1.0.9] - 2026-07-22

### Changed
- Updated model card and dataset card to follow requirements from AI Act

## [1.0.8] - 2025-11-24

### Added
- Added linting rules to reduce review work in PRs
- Added exception for using `X` as a variable name for the pep8-naming linter

## [1.0.7] - 2025-10-28

### Added
- Added GitHub pull request template

### Changed
- Excluded docs folder from filecheck GH action, to prevent the action from failing when QMS docs are added as a git submodule

## [1.0.6] - 2024-05-23

### Removed
- Removed Sphinx documentation from the template

### Changed
- Changed readme to use uv instead of pip
- Update GitHub actions to use uv
- Default to use Python 3.12

### Added
- Added a post install script to install nbstripout and set it up

## [1.0.5] - 2024-04-04

### Added
- Added some shields to the README

### Changed
- Updated Python version
- Updated GitHub actions
- Updated tools to use ruff

### Fixes
- Fixes ruff linting setting to prevent deprecation warning

## [1.0.4] - 2024-02-02

### Fixed
- Updated VS Code organizeImports settings

## [1.0.3] - 2023-12-05

### Added
- Added an example model card in the `docs/` folder

### Changed
- Changed to location of example dataset card to `docs/` folder

## [1.0.2] - 2023-12-05

### Added
- Added nbstripout to automatically delete notebook outputs as git filter

### Fixed
- Moved deploy script to project folder

## [1.0.1] - 2023-11-24

### Added
- Added an example dataset card in `data/`

### Changed
- Changed default linter from flake8 to ruff and removed setup.cfg file

## [1.0.0] - 2023-09-18

### Added
- Added Changelog to template project and added explanation in README

### Fixed
- Moved requirements.txt file in the project folder
