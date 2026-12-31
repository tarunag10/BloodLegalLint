# Repository instructions

This is an experimental all-Blood deterministic legal linter. Read the upstream Blood skill (`blood guide` and the installed skill) before editing `.blood` files. Pin Blood 0.0.28; do not upgrade dependencies silently. Keep the review pipeline local and read-only. Preserve report v1 and rule IDs. Use synthetic fixtures only. Do not claim legal completeness or performance improvement without evaluation.

Run `blood check`, `blood lint`, `blood test --engine native`, `blood build -o legallint` and `sh scripts/smoke.sh ./legallint`. Also exercise `blood test --engine vm rules_tests.blood document_tests.blood` when possible. Report refusals and failures honestly. No changes to legal documents are permitted without a separate explicit feature and review.
