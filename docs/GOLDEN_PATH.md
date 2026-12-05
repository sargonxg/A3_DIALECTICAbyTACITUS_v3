# Golden path · welcome demo + doctor

Canonical inspect path for DIALECTICA (A3). Advantage: [ADVANTAGE.md](ADVANTAGE.md).

```sh
bash scripts/doctor.sh
bash scripts/demo_welcome.sh
```

Supported engineer toolchain: **Rust 1.95.0** (install via doctor/toolchain docs). Cargo.toml MSRV 1.81 is a compatibility floor only — not the day-to-day pin.

## Boundaries

- Research engine; interfaces may change.
- Secret hygiene: never commit provider credentials; demos use fixtures.
