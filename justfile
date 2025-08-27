default:
  @just --list

pre-commit:
  pre-commit run --all-files

lint:
  cargo clippy --workspace --all-targets -- -D warnings
  cargo fmt --all -- --check

test:
  cargo test --workspace

build *ARGS:
  cargo build {{ARGS}}

watch *ARGS:
  nixGL bacon --job run -- -- {{ ARGS }}

run *args:
  nixGL cargo run {{args}}
