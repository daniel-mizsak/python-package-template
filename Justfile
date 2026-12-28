@_:
    just --list --unsorted

[group("lifecycle")]
clean:
    rm -rf \
        .artifacts \
        .cache \
        .coverage \
        .nox \
        .pytest_cache \
        .ruff_cache \
        megalinter-reports \
        .venv
    find . -type f -name ".DS_Store" -delete
    find . -type d -name "__pycache__" -exec rm -r {} +

[group("lifecycle")]
install *args:
    uv sync --all-groups {{ args }}

[group("lifecycle")]
upgrade:
    just install --upgrade

[group("lifecycle")]
fresh: clean install

[group("qa")]
lint:
    uv run --locked ruff check
    uv run --locked ruff format --diff

[group("qa")]
type:
    uv run --locked ty check

[group("qa")]
deptry:
    uv run --locked deptry src

[group("qa")]
test *args:
    uv run --locked pytest {{ args }}

[group("qa")]
test-all-python:
    uv run --locked nox --error-on-missing-interpreters

[group("qa")]
coverage:
    uv run --locked coverage run --module pytest

    uv run --locked coverage report --include='tests/*' --fail-under=100 --show-missing

    uv run --locked coverage report --include='src/python_package_template/*' --show-missing
    uv run --locked coverage xml --include='src/python_package_template/*'
    uv run --locked coverage html --include='src/python_package_template/*'

[group("qa")]
check-all: lint type deptry test-all-python coverage

[group("qa")]
megalinter:
    just clean
    trap 'just install' EXIT; npx mega-linter-runner --flavor ci_light --env "MEGALINTER_CONFIG=.github/linters/.megalinter.yml"

[group("qa")]
prek:
    uv run --locked prek run --all-files

[group("build")]
build-documentation:
    uv run --locked --group docs zensical build --clean

[group("build")]
build-package:
    uv build --out-dir .artifacts/dist

[group("build")]
build-all: build-documentation build-package

[group("serve")]
serve-documentation:
    uv run --locked --group docs zensical serve --open
