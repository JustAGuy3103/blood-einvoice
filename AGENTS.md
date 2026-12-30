This is a Blood workspace: `lib` (package `einvoice`) and `cli` (package `einvoice_cli`).

- Everything is in English: code, comments, messages and docs.
- Run `blood guide` for syntax and `blood guide std` for the standard library.
- Run `blood check`, `blood lint` and `blood test` after edits.
- "Changing it" in `README.md` says which file to edit for which change.
- Keep reading (`lib/read_*.blood`), rules (`lib/rules/`) and output (`cli/report.blood`) separate.
- Every rule needs a row in `lib/rules_tests.blood`.
- Rule ids and tolerances follow the official EN 16931 and XRechnung Schematron files. Check them
  there, not from memory. The library's own rules use the prefix `EINV`.
