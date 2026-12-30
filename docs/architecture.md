# Native architecture

## Boundaries

The CLI uses Blood's `std.sys.Fs`, `std.sys.Stdio` and environment services. Analysis rules are pure functions. The only package dependencies are upstream pure-Blood ZIP, XML and regex libraries, locked to the 0.0.26 release commit. No foreign-language application runtime is used.

Read paths are explicit, files are not modified, and ZIP entries are decoded from memory, never extracted to disk. Read limits: 32 MiB per source file; 8 MiB individual ZIP member/XML, 64 MiB declared aggregate inflation; 4,096 ZIP entries; 256 XML nesting levels; 1,000 documents per traversal; depth 32. The bounded traversal skips symlink entries, temporary Word lock files and hidden names. `lstat` and no-follow regular-file reads reduce symlink exposure; run only against a trusted local directory because directory mutations/races are not sandboxed by this tool.

The Word adapter handles `word/document.xml`, using XML token scanning and joined `w:t` runs, paragraph breaks, tables, entities, and inline whitespace. It refuses tracked changes and declaration tokens. It is not a complete OOXML validator: headers, footers, footnotes, endnotes, comments, drawings, embedded files, textboxes, styles and field-code resolution are not implemented. It does not perform external relationship fetching.

## Pipeline and integration

The pure functions `lint`, `compare`, `clauses`, `definitions`, and `extract_xml` are the reusable seams. The CLI orchestrates bounded input and renders text or the versioned JSON report. `schemas/report-v1.schema.json` is the wire contract. ClausePilot can invoke a local verified binary, inspect its exit status and parse the result, then submit only selected paragraphs to a model under its own permission and privacy policy. No integration into the existing ClausePilot repository is performed here.

## Performance approach

Candidate phrases and numbering use maps/sets and repeat counts; the ZIP and regex engines come from Blood. Definition scanning and version comparison still include nested scans and should be profiled before larger deployments. The prototype has no performance or latency SLA. The synthetic benchmark is reproducible but does not demonstrate superiority to any other language or product.
