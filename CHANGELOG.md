# Changelog

Newest version first. Each version lists what changed and what does not work.

## 0.1.1 (2027-01-01)

### Fixed

- The library builds with Blood 0.0.30 again. Blood 0.0.29 renamed `Decimal.round_dp_with` to
  `round_dp`, which the check of the invoice totals uses.

### Changed

- The project is pinned to Blood 0.0.30, because that version refuses projects with an older pin.

### Does not work

- Blood 0.0.28 and older: stay on 0.1.0 there.
- PDF files (ZUGFeRD, Factur-X): take the CII XML out of the PDF first.
- A full conformance check: XML schemas, code lists, IBANs and VAT category rules are not checked.

## 0.1.0 (2026-12-30)

The first release: reads UBL and CII invoices and checks 46 rules of EN 16931 and XRechnung.

### Does not work

- Blood 0.0.29 and newer: the build stops with ``no method `.round_dp_with` ``. Use 0.1.1.
- PDF files and a full conformance check, as in 0.1.1.
