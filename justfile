set shell := ["sh", "-cu"]
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

rust_toolchain := if os() == "windows" { "1.98.0-" + arch() + "-pc-windows-msvc" } else { "1.98.0" }

default:
    @vx just@1.59.0 --list

rust-check:
    vx rustup toolchain install {{rust_toolchain}} --profile minimal --component clippy --component rustfmt
    vx cargo +{{rust_toolchain}} test --all-targets
    vx cargo +{{rust_toolchain}} clippy --all-targets -- -D warnings

python-check python_version="3.12.16":
    vx uv run --directory packages/auroraview-ai --no-project --python "$(vx python@{{python_version}} -c 'import sys; print(sys.executable)')" --with-editable . --with pytest --with pytest-asyncio --with ruff ruff check src tests
    vx uv run --directory packages/auroraview-ai --no-project --python "$(vx python@{{python_version}} -c 'import sys; print(sys.executable)')" --with-editable . --with pytest --with pytest-asyncio --with ruff python -m pytest tests -v
