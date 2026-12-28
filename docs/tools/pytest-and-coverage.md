# Pytest and Coverage

## Pytest

[Pytest](https://docs.pytest.org/en/stable/){target} discovers and runs the tests in the `tests/` directory.
The `[tool.pytest]` section of `pyproject.toml` defines the test settings.

Call `pytest` by running:

```bash
uv run --locked pytest
```

Or (preferably) use `just`:

```bash
just test
```

## Coverage

[Coverage.py](https://coverage.readthedocs.io/en/latest/){target} measures which lines and branches the tests exercise.
Use `just coverage` to run pytest and generate coverage reports.

```bash
just coverage
```

The recipe requires 100% coverage of the test code and reports package coverage without a minimum threshold.
