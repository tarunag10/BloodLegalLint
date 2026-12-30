# Contributing

Use Blood 0.0.26, install Clang 16+, fetch the locked dependencies, and run `blood check`, `blood lint`, `blood test --engine native`, `blood build -o legallint`, and `sh scripts/smoke.sh ./legallint` before submitting. Use only original synthetic fixtures or clearly licensed public material. Maintain stable IDs and JSON types; add both a positive test and a negative control for each rule change. Document unsupported inputs and any change in rule meaning. Do not add network calls, LLM requirements, source-document writes, or automatic legal edits to the review path.
