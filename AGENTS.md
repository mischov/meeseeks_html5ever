# Agent Instructions

Meeseeks_Html5ever is an Elixir library that parses HTML and XML for [Meeseeks](https://github.com/mischov/meeseeks) through a Rust NIF.

- `lib/` has the Elixir API and the `RustlerPrecompiled` setup
- `native/meeseeks_html5ever_nif/` has the Rust crate
- `test/` has the tests, which exercise the NIF from Elixir

Follow [CONTRIBUTING.md](CONTRIBUTING.md) for branch names, commit messages, tests, and pull requests.

## Setup

1. Install [mise](https://mise.jdx.dev) and [rustup](https://rustup.rs), and make sure `cargo` is on your `PATH`
2. Run `mise install` to get the Erlang and Elixir versions in `mise.toml`
3. Run `mix deps.get`

rustup installs the Rust version in `rust-toolchain.toml` when it is needed. Do not add Rust to `mise.toml`, because mise would override `rust-toolchain.toml`.

## Checks

Run these before committing:

```sh
MEESEEKS_HTML5EVER_BUILD=1 mix test
mix format --check-formatted
(cd native/meeseeks_html5ever_nif && cargo fmt --all -- --check)
```

Always set `MEESEEKS_HTML5EVER_BUILD=1`. Without it, Mix looks for the precompiled NIF of the released version, so compilation fails if there is no checksum file, and changes to the Rust code go untested if there is one.

## Compatibility

Support the same versions as [Rustler](https://github.com/rusterlium/rustler#supported-otp-and-elixir-versions): the newest three major Erlang/OTP versions and the newest three minor Elixir versions. When these change, update the CI matrix, `README.md`, and `CHANGELOG.md` together.

Dropping support for a version needs a new minor version. Meeseeks depends on `~> 0.x.0` of this library, so a new minor version also needs a Meeseeks release.

## Releases

Only release when a maintainer asks, and follow [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md). Do not push a tag for any other reason, because every pushed tag publishes a GitHub release.
