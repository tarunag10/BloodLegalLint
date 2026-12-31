# BloodLegalLint

**An ESLint-style static analyser for legal documents, written in [Blood](https://github.com/anomalyco/blood).**

BloodLegalLint detects observable drafting inconsistencies locally, before an agreement reaches an AI model or a human reviewer. It is an independent CodeCounsel project, not an official Blood project. No LLM, subscription, telemetry, server, or document upload is needed.

> **Experimental 0.1.0.** Blood itself is pre-alpha. The rules are deterministic but intentionally limited; findings are review leads, not conclusions about enforceability or legal sufficiency. Do not use a clean report as assurance that a contract is correct.

## Quick start

Install the pinned Blood **0.0.28** toolchain and Clang 16+ (macOS Apple Silicon or Linux x86-64/arm64):

```sh
git clone https://github.com/tarunag10/BloodLegalLint.git
cd BloodLegalLint
sh scripts/install-blood.sh
export PATH="$HOME/.local/blood-0.0.28:$PATH"
blood pkg fetch
blood check
blood test
blood build -o legallint
./legallint examples/agreement.txt
```

If Blood is already installed at exactly 0.0.28, skip `install-blood.sh`. The package lock pins the upstream ZIP, XML and regex libraries. Compilation does not require a separate document-processing service. The initial dependency fetch needs internet access; subsequent review is offline.

## Usage

```sh
# Check a Word file or plain UTF-8 text
legallint agreement.docx
# Compare versions, optionally making specific baseline clauses protected
legallint agreement.docx --compare previous.docx --protect 4 --protect 7.2
# Recursive folder report (JSON on stdout)
legallint transaction-folder/ --report > findings.json
# JSON for ClausePilot or CI
legallint agreement.docx --json
```

Use `./legallint` when invoking a locally built binary. Result codes: **0** no findings reported, **1** findings, **2** processing or usage error. Errors remain visible in JSON alongside any successfully reviewed documents. Typical source locations are one-based paragraphs; zero identifies a document-level or baseline finding. Reports contain document-derived text and should be kept confidential.

## Rules

| Code | Detection | Default severity |
|---|---|---|
| LL001 | Repeated capitalised phrase with no detected definition | Warning |
| LL002 | Quoted defined term with no occurrence outside its definition paragraph | Warning |
| LL003 | Explicit `clause N` reference to missing body clause | Error |
| LL004 | Explicit `Schedule N/A` without a detected heading | Error |
| LL005 | Duplicate, missing or out-of-order explicit clause numbers | Error / warning |
| LL006 | Inconsistent named-party values in repeated labelled fields | Warning |
| LL007 | Inconsistent repeated date-labelled fields | Warning |
| LL008 | Conflicting repeated numeric-labelled fields | Warning |
| LL009 | Conflicting repeated currency-labelled fields | Warning |
| LL010 | Explicit `Annex N/A` without a detected heading | Error |
| LL011 | Unresolved placeholder markers, e.g. `[insert ...]`, `[TBC]`, `{{...}}` | Error |
| LL012 | Clause numbering changes, additions or removals against a baseline | Warning |
| LL013 | Missing or changed explicitly protected baseline clause | Error |
| LL014 | Word automatic numbering detected; explicit labels may be incomplete | Warning |
| LL000 | Internal rule failure | Error |

The engine uses explicit, visible textual clause numbers and canonical labels, rather than attempting to infer legal meaning. See [rule semantics](docs/rules.md) for exact supported forms, false positive risks and examples.

## Architecture

```text
DOCX / TXT / MD
      |
Bounded read + ZIP/XML extraction (Blood, read-only)
      |
Paragraph sequence / explicit clause index
      |
Deterministic lint rules + optional baseline comparison
      |
Human-readable findings or versioned JSON report
      |
ClausePilot / legal engineer / CI review
```

- `document.blood`: native ZIP/XML extraction, bounds and input refusal.
- `rules.blood`: rule engine and version comparison.
- `model.blood`: findings and report contract.
- `main.blood`: CLI, traversal and orchestration.
- `*_tests.blood`: native Blood unit and integration coverage, including in-memory filesystem and DOCX archives.
- `schemas/`: report interoperability for ClausePilot and other clients.
- `examples/`: synthetic contracts, no client data.
- `scripts/`, `benchmarks/`, `.github/`: repeatable build, smoke checks, benchmark and CI.

## Development

```sh
blood pkg fetch
blood check
blood lint
blood test --engine native
blood test --engine vm rules_tests.blood document_tests.blood # pure tests only
blood build -o legallint
sh scripts/smoke.sh ./legallint
sh benchmarks/run.sh ./legallint
```

The benchmark reports measured time and does not claim a speedup compared with other tools. See [architecture](docs/architecture.md), [roadmap](docs/roadmap.md), [contributing](CONTRIBUTING.md) and [security](SECURITY.md).

## Blood fleet

Part of the [BloodWorks](https://github.com/tarunag10/BloodWorks) Blood fleet — hub README, [catalog](https://github.com/tarunag10/BloodWorks/blob/main/catalog.json) and the generated [verification ledger](https://github.com/tarunag10/BloodWorks/blob/main/docs/FLEET_VERIFICATION.md).

<details>
<summary>All 30 Blood repositories</summary>

- [BloodWorks](https://github.com/tarunag10/BloodWorks) — hub: catalog, ledger, shared packages
- [Blood-AI-Switchboard](https://github.com/tarunag10/Blood-AI-Switchboard)
- [BloodAPI](https://github.com/tarunag10/BloodAPI)
- [BloodAgentOS](https://github.com/tarunag10/BloodAgentOS)
- [BloodBenchmark](https://github.com/tarunag10/BloodBenchmark)
- [BloodBrowser](https://github.com/tarunag10/BloodBrowser)
- [BloodBuild](https://github.com/tarunag10/BloodBuild)
- [BloodCache](https://github.com/tarunag10/BloodCache)
- [BloodCode](https://github.com/tarunag10/BloodCode)
- [BloodContextForge](https://github.com/tarunag10/BloodContextForge)
- [BloodContract](https://github.com/tarunag10/BloodContract)
- [BloodDB](https://github.com/tarunag10/BloodDB)
- [BloodDeploy](https://github.com/tarunag10/BloodDeploy)
- [BloodDocument](https://github.com/tarunag10/BloodDocument)
- [BloodDrive](https://github.com/tarunag10/BloodDrive)
- [BloodEvidence](https://github.com/tarunag10/BloodEvidence)
- [BloodFlow](https://github.com/tarunag10/BloodFlow)
- [BloodGit](https://github.com/tarunag10/BloodGit)
- [BloodInference](https://github.com/tarunag10/BloodInference)
- [BloodLegalLint](https://github.com/tarunag10/BloodLegalLint)
- [BloodObserve](https://github.com/tarunag10/BloodObserve)
- [BloodQueue](https://github.com/tarunag10/BloodQueue)
- [BloodReason](https://github.com/tarunag10/BloodReason)
- [BloodRegulatory](https://github.com/tarunag10/BloodRegulatory)
- [BloodResearch](https://github.com/tarunag10/BloodResearch)
- [BloodStudio](https://github.com/tarunag10/BloodStudio)
- [BloodTerminal](https://github.com/tarunag10/BloodTerminal)
- [BloodTest](https://github.com/tarunag10/BloodTest)
- [BloodTransaction](https://github.com/tarunag10/BloodTransaction)
- [BloodVector](https://github.com/tarunag10/BloodVector)

</details>

## License

MIT. Blood and its first-party packages have their own MIT license and notices. No upstream source is copied into this repository.
