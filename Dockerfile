FROM rust:1-bookworm@sha256:2c873f08f668851095c2df73442a1a3097ba696d5a3ad46b05b52b69cf6b2e19 AS source
WORKDIR /work
COPY Cargo.toml Cargo.lock ./
COPY src ./src

FROM source AS check
RUN rustup component add rustfmt clippy && cargo fetch --locked
COPY tests ./tests
RUN --network=none cargo fmt --check \
 && cargo clippy --offline --locked --all-targets -- -D warnings \
 && cargo test --offline --locked
