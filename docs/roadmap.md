# Roadmap

## 0.1 foundation (this repository)

- Native Blood CLI, deterministic rule families, DOCX main-story extraction, plain UTF-8 text, folder reports, explicit clause version comparison and protected IDs.
- Versioned JSON schema, synthetic fixtures, unit tests, smoke tests, CI and reproducible benchmark.

## Next milestones

1. **OOXML fidelity:** resolve `numbering.xml`, paragraph style inheritance, Word fields, cross-reference ranges and annexes; retain paragraph IDs and source spans. Review tracked changes using explicit current/baseline modes rather than merging them.
2. **Rule precision:** configurable jurisdiction/practice-area dictionaries, allowlists, term aliases, scope-aware definitions, labelled-value normalisation, words-versus-figures monetary checks, date interpretation and duplicate/protected-ID ambiguity checks.
3. **Transaction-wide analysis:** explicit reference graph across named files, schedules, annexes and execution copies; no guessing equivalences from filenames alone.
4. **Integrations:** ClausePilot preflight button, editor/Word add-in diagnostics, SARIF output, rule configuration and suppression audit records, standalone practice-tool integrations.
5. **Quality:** public synthetic and permissively licensed benchmark corpus, precision/recall per rule, adversarial OOXML fixtures, fuzzing, Linux/macOS CI matrix, native packaging and signed releases after independent review.
6. **Performance:** profile on long contracts; use indexed definitions, cached compilation, incremental document changes and parallel folder scans only where results remain deterministic.

No roadmap item is represented as shipped. Upstream Blood is pre-alpha; review parser and compiler changes when upgrading.
