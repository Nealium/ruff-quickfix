# run application
run:
    uv run ruff-quickfix

# build application
build:
    uv build

# run tests
test:
    uv run pytest

# run coverage
cov:
    uv run pytest --cov=ruff_quickfix

# output coverage report
report:
    uv run coverage report -m
