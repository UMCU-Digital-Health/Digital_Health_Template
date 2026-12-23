# AGENTS.md

Guidelines for AI coding agents working in this repository.

## Coding style

- Follow [PEP 8](https://peps.python.org/pep-0008/), including its naming
  conventions. Ruff checks part of this, but not all of it.
- Only write comments to explain why a choice was made. Do not write comments
  that describe what the code does.
- Write docstrings in NumPy style (summary line, then `Parameters`, `Returns`,
  `Attributes` sections where relevant).
- Add type hints to every function and method signature, using modern syntax
  (`list[str]`, `X | None`).

## Language

- Code, comments, docstrings and commit messages are written in English.
- End-user documentation is written in Dutch.

## Checks

Before reporting a change as done, run and fix any issues from:

```bash
uv run ruff check .
uv run ruff format .
uv run ty check
```

## Tests

- Only add tests for new functionality, or when the user asks for them. Do not
  add tests retrospectively for existing code.
- Use `pytest` (with `monkeypatch` for mocking) to cover smoke tests and simple
  edge cases.
- After adding tests, ask the user whether the tests cover enough.

## Dependencies

- Ask the user before adding a new dependency. Once approved, add it with
  `uv add`.

## Changelog and versioning

- While working, changelog lines may already be added under `[Unreleased]` in
  `CHANGELOG.md`, following
  [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).
- The version number is only set when the user wants to create a PR: then move
  the `[Unreleased]` entries under a new version heading and bump the version
  in `pyproject.toml` following
  [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Documentation

When a change affects behaviour, keep the documentation up to date:

- `README.md`: Generic info about the project, should at least include a list of
  applications or cli
- `docs/`
  - `model_card.md`: Information about the model used
  - `dataset_card.md`: Information about the dataset, do not read the input
    data when updating the file, but ask the user if updates are needed
  - `technical_documentation`: QMS files, don't update but remind user when
    these files should be updated e.g. due to a new feature introducing a new risk

## Git

- Only commit or push when the user explicitly asks.

## Off-limits without asking

- Never read or edit `.env` or other secrets. Add new variables to
  `.env.example` instead.
- Do not run any `.sh` scripts, and do not deploy to Posit
  Connect.
- Never run CLIs or scripts against the ACC or PROD databases; only use
  `DB_ENVIRONMENT=DEBUG`.
- Never read data files, for example `.csv`, `.parquet` and other file formats;
  when in doubt ask the user.
