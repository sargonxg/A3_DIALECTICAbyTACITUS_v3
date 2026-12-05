# Security advisories · DIALECTICA A3

## zip crate (resolved)

Dependabot previously reported six alerts on the `zip` dependency used by `dialectica-compiler` for capsule archives (GHSA-m665-v7pm-7grj, GHSA-q7v9-x93c-xqv3, GHSA-8hxf-qr8p-62x4 — duplicated across alert numbers).

**Resolution:** `zip` bumped from `4.2.0` / lock `4.6.1` to **`9.9.0`** (patched line starts at 9.0.5 for the critical dual-header issue). Capsule archive unit tests pass after the `ZipFile::name()` Result API adjustment.

No secrets or credentials are involved; capsule ZIPs are local research artefacts, not untrusted internet archives by default — still upgraded to clear Dependabot.
