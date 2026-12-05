# Advantage: DIALECTICA (A3) for a policy engineer

**What you get:** a portable PRAXIS Capsule that keeps substrate (sources, spans, temporal ledger, graph) and guidance (methods, caveats, review decisions, output contracts) together. Context for briefs and agents stays inspectable instead of disappearing into chat history.

**Concrete inspectable win today:** the golden policy fixture plus CLI `welcome` / `doctor` / `validate` / `inspect` — no cloud credentials required for the local contract path.

**What you do not get:** finished cloud ingestion, OCR, auth, or a production PRAXIS deployment. Treat fixture validation as contract health, not domain accuracy.

## Verify in under 10 minutes

```sh
bash scripts/doctor.sh
bash scripts/demo_welcome.sh
```

The demo script:

1. Checks the pinned Rust toolchain
2. Prints `dialectica welcome` (operator loop and outputs)
3. Prints scaffold `doctor` (capsule spec / compiler id)
4. Validates and inspects `fixtures/golden-policy-capsule/expected-bundle`

Most concrete fixture path:

- `fixtures/golden-policy-capsule/` — build request, source pack, proposals, review decisions, expected bundle/diff
- Start at `fixtures/README.md` and `fixtures/golden-policy-capsule/expected-bundle/`

See also: [TOUR.md](TOUR.md), [ABOUT_DIALECTICA.md](ABOUT_DIALECTICA.md), [LOCAL_DEVELOPMENT.md](LOCAL_DEVELOPMENT.md).

## Toolchain (MSRV vs supported pin)

Day-to-day engineering uses **Rust 1.95.0** from `rust-toolchain.toml` (doctor installs/checks this). `Cargo.toml` `rust-version = "1.81"` is a **compatibility floor only** — not the supported engineer path for demos/CI.
