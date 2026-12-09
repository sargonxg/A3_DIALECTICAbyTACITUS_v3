# Security advisories · DIALECTICA A3

## zip crate (resolved)

Dependabot previously reported six alerts on the `zip` dependency used by `dialectica-compiler` for capsule archives (GHSA-m665-v7pm-7grj, GHSA-q7v9-x93c-xqv3, GHSA-8hxf-qr8p-62x4 — duplicated across alert numbers).

**Resolution:** `zip` bumped from `4.2.0` / lock `4.6.1` to **`9.9.0`** (patched line starts at 9.0.5 for the critical dual-header issue). Capsule archive unit tests pass after the `ZipFile::name()` Result API adjustment.

No secrets or credentials are involved; capsule ZIPs are local research artefacts, not untrusted internet archives by default — still upgraded to clear Dependabot.

## December 2026 dependency audit (partial remediation)

The [resolver and audit receipt](https://github.com/sargonxg/A3_DIALECTICAbyTACITUS_v3/actions/runs/48349096511) records compatible updates to serde_json 1.0.157, tokio 1.53.3 and pin-project-lite 0.2.19. These remove the identified JSON and Tokio vulnerability findings and the yanked pin-project-lite version, but **do not clear the entire audit**.

Remaining vulnerabilities:
- RUSTSEC-2026-0202: cxx 1.0.138, pinned by lbug 0.17.1; native graph migration required.
- RUSTSEC-2026-0620: curve25519-dalek 4.1.3 via ed25519-dalek 2.2.0; signature and verification compatibility must be tested on migration.

The attempted direct CXX upgrade was rejected by Cargo because of the exact upstream pin. The [open migration tracker](https://github.com/sargonxg/A3_DIALECTICAbyTACITUS_v3/issues/10) sets out the native graph and cryptographic release gates. No audit exceptions were added. Do not treat a passing functional test suite or this incremental lockfile repair as clearance for untrusted input, production cryptography or hosted deployment.
