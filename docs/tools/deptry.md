# Deptry

[Deptry](https://deptry.com/){target} compares imports in `src/` with the dependencies declared in `pyproject.toml`.
It flags missing and unused dependencies, direct imports of transitive dependencies, and runtime imports of development tools.

Call `deptry` by running:

```bash
uv run --locked deptry src
```

Or (preferably) use `just`:

```bash
just deptry
```
