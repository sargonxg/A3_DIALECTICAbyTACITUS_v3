<p align="center">
  <img src="assets/dialectica-mark.svg" alt="DIALECTICA by TACITUS" width="820">
</p>

[Engineer tour](docs/TOUR.md) · [Advantage (<10 min)](docs/ADVANTAGE.md)

<p align="center">
  <img src="https://img.shields.io/badge/status-active%20experimental-blue" alt="Active experimental project">
  <img src="https://img.shields.io/badge/Rust-2021-orange?logo=rust" alt="Rust 2021">
  <img src="https://img.shields.io/badge/license-Apache--2.0-blue" alt="Apache 2.0">
  <a href="https://github.com/sargonxg/A3_DIALECTICAbyTACITUS_v3/actions/workflows/docs.yml"><img src="https://github.com/sargonxg/A3_DIALECTICAbyTACITUS_v3/actions/workflows/docs.yml/badge.svg?branch=main" alt="Documentation workflow"></a>
</p>

# DIALECTICA


**Verify in ~10 minutes:** [docs/GOLDEN_PATH.md](docs/GOLDEN_PATH.md)
> **Security status:** this repository currently has open Dependabot advisories (~6; zip advisories). Review Dependabot PRs before production reuse; do not treat a green local test suite as a cleared dependency posture.


<!-- tacitus-practical-entry -->
## Purpose, code and a playable introduction

Build, validate and inspect portable context bundles that preserve evidence, guidance, review state and export rules.

**Experimental context engine.** [Current local/native verification and pinned graph command](docs/LOCAL_VERIFICATION_2026-11-12.md). Active Rust experiment with its own capsule contract. Full cloud ingestion and PRAXIS integration remain incomplete.

[Setup, code walkthrough, research & verification](TACITUS_GUIDE.md) · [Play the original 8-bit teaching adventure](tacitus-demo/index.html) · [Demo credits](tacitus-demo/CREDITS.md)

![The original House of Evidence teaching adventure; synthetic case, separate from this project’s runtime](tacitus-demo/mansion.png)

Research: [RAG](https://arxiv.org/abs/2005.11401), [long-context evidence use](https://arxiv.org/abs/2307.03172), [GraphRAG](https://arxiv.org/abs/2404.16130). [What TACITUS borrows, adds and still needs to measure](https://github.com/sargonxg/sargonxg/blob/main/docs/RESEARCH_AND_DESIGN.md).
<!-- /tacitus-practical-entry -->


**The TACITUS context-capsule engine for PRAXIS.**

DIALECTICA is a Rust-first system for building, validating, reviewing, storing, and exporting portable context objects. A PRAXIS Capsule keeps evidence, temporal status, graph structure, analytical guidance, review decisions, caveats, and output rules together so that analysts and AI agents can work from the same inspectable context.

> **Active experimental software.** DIALECTICA has functioning local contracts, fixture workflows, capsule archives, import receipts, MCP tools, and API surfaces. It is not yet a complete cloud ingestion product or a production PRAXIS deployment.

## 30-second read

- **Problem:** ordinary prompts and chat histories lose source trails, temporal status, reviewed language, and the reasoning constraints that make policy work defensible.
- **Approach:** compile source material and expert guidance into a typed capsule with explicit provenance, review gates, and portable views.
- **Current implementation:** schema validation, source-pack checks, deterministic fixture extraction, capsule archive writing, context-pack export, local import receipts, MCP tools, and Axum fixture APIs.
- **Not yet complete:** production document ingestion, OCR, authentication, durable cloud jobs, live-provider evaluation, and full PRAXIS frontend integration.

## What is a PRAXIS Capsule?

A capsule is a portable bundle with two related layers:

1. **Substrate:** the sources, spans, entities, claims, temporal state, graph, metadata, and provenance available for analysis.
2. **Guidance:** the methods, review notes, caveats, terminology, audience constraints, and output contracts that shape how the substrate may be used.

A capsule is intended to make context inspectable rather than invisible. Reviewers should be able to see what was extracted, what was inferred, what changed, which language was approved, and what remains uncertain.

Typical capsule contents include:

- a manifest and stable identifiers;
- a source ledger with document and span references;
- a temporal ledger for current, stale, superseded, contested, predicted, or unknown states;
- typed entities and relationships in `graph.jsonld`;
- reasoning guidance and domain-specific analytical tools;
- review decisions, caveats, and unresolved questions;
- language and audience constraints;
- output contracts for briefs, memos, scenarios, plans, and agent workflows;
- generated views for PRAXIS, MCP clients, and human inspection.

## Capsule classes

| Class | Primary purpose |
| --- | --- |
| **User** | Mandate, organization, audience, preferences, decision horizon, and working constraints |
| **Situation** | Events, actors, claims, interests, evidence, uncertainty, and live context |
| **Tool** | Analytical methods, intellectual frameworks, heuristics, and known failure modes |
| **Output** | Artifact lineage, citations, caveats, reuse rules, and handoff context |

The classes share a common contract but carry different content and review requirements.

## Architecture

```text
sources + notes + feeds + expert review
                  │
                  ▼
        validation and source ledger
                  │
                  ▼
     extraction and semantic planning
                  │
          ┌───────┴────────┐
          ▼                ▼
   temporal ledger     typed graph
          │                │
          └───────┬────────┘
                  ▼
        guidance and review gates
                  │
                  ▼
      portable PRAXIS Capsule archive
                  │
        ┌─────────┼─────────┐
        ▼         ▼         ▼
      PRAXIS     MCP      human review
```

The workspace separates capsule contracts, building, extraction, compilation, graph handling, storage, evaluation, CLI, API, MCP, task handling, and contract tests. The JSON and archive contracts are intended to remain more stable than any single model provider or deployment architecture.

## Local inspection

Requirements: Rust **1.95.0** matching `rust-toolchain.toml` (with `rustfmt` and `clippy`). Cargo.toml `rust-version = "1.81"` is a compatibility floor only — not the day-to-day pin. Run the bootstrap check first:

```bash
git clone https://github.com/sargonxg/A3_DIALECTICAbyTACITUS_v3.git
cd A3_DIALECTICAbyTACITUS_v3
bash scripts/doctor.sh
cargo test --workspace
cargo run -p dialectica-cli -- welcome
```

The fixture path is the appropriate starting point because it exercises contracts without implying that external-provider and cloud paths are production-ready. Review the coding ledger before relying on any capability claim.

## Repository map

| Path | Role |
| --- | --- |
| `crates/dialectica-capsule` | Capsule schemas, validation, and archive contracts |
| `crates/dialectica-builder` | Capsule assembly and build workflow |
| `crates/dialectica-extractor` | Structured extraction interfaces |
| `crates/dialectica-compiler` | Compilation and generated views |
| `crates/dialectica-graph` | Typed graph handling |
| `crates/dialectica-store` | Storage interfaces and receipts |
| `crates/dialectica-eval` | Evaluation surfaces |
| `crates/dialectica-cli` | Local command-line interface |
| `services/dialectica-api` | Axum API surface |
| `services/dialectica-mcp` | MCP tools and resources |
| `services/dialectica-task-handler` | Background-task boundary |
| `tests/dialectica-contract-tests` | Cross-component contract tests |

## TACITUS system map

```text
PRAXIS      analyst-facing workbench and agentic workflow surface
DIALECTICA  context-capsule compiler, review engine, and portable context layer
AGON        experimental evidence and conflict-perception engine
KAIROS      experimental temporal-analysis engine
TCGC        benchmark for structural conflict reasoning
```

The projects are complementary, not interchangeable. AGON and KAIROS may contribute typed analytical objects; DIALECTICA packages reviewed context and guidance; PRAXIS is the user-facing environment; TCGC provides an evaluation surface.

## Evidence and review boundaries

A valid capsule can still contain a mistaken extraction, an incomplete source base, or an analyst judgment that should be contested. Signatures and hashes establish integrity and lineage; they do not establish factual truth. Review status should never be presented as a substitute for source criticism, domain expertise, or institutional accountability.

Before processing sensitive material, review credential handling, provider data paths, storage, logs, access control, export behavior, and retention. Do not use experimental capsules to make unattended legal, employment, clinical, security, eligibility, or other high-impact decisions about individuals.

## Documentation

- [Documentation map](docs/README.md)
- [Current coding ledger](docs/CODING_LEDGER.md)
- [Next build plan](docs/NEXT_CODE_BUILD_PLAN.md)
- [Product definition](docs/ABOUT_DIALECTICA.md)
- [Build instructions](docs/DIALECTICA_v3_BUILD_INSTRUCTIONS.md)
- [MCP capsule builder](docs/CODEX_MCP_CAPSULE_BUILDER.md)

The coding ledger is the authoritative statement of implemented, partial, planned, and blocked work.

## License

Apache License 2.0. See [LICENSE](LICENSE).
