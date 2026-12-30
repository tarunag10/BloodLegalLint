# Initial verification record

Tested with Blood 0.0.26 (`9278c48e`, store vintage `33f2e756`) and Clang 19.1.7 on Linux x86-64. The compiler archive matched the published SHA-256 checksum. The package lock records the three first-party package content hashes and the exact upstream commit.

| Gate | Observed result |
|---|---|
| `blood --frozen check` | Passed |
| `blood --frozen lint` | 0 findings |
| `blood --frozen test --engine native` | 48 passed, 0 failed, 0 refused |
| `blood --frozen test --engine vm rules_tests.blood document_tests.blood` | 45 passed, 0 failed, 0 refused |
| `blood --frozen build -o build/legallint` | Passed |
| `sh scripts/smoke.sh ./build/legallint` | Passed (real CLI, text, comparison, JSON, error exit, ZIP-packaged DOCX) |

The VM test scope excludes three filesystem service integration tests because Blood's VM refuses host effects, including in-memory filesystem effects; all three pass in native execution.

Synthetic sample: 1,000 explicit numbered paragraphs (40,893 bytes) processed in 0.0037 s wall time; 10,000 paragraphs (418,894 bytes) processed in 0.0215 s. These are single local runs including process startup and JSON capture, not a representative legal corpus, comparative benchmark, or performance guarantee.

No production or client documents were used. macOS, Windows, full OOXML coverage, hostile-document fuzzing, and legal corpus precision/recall have not been validated. CI is configured for further testing on GitHub.
