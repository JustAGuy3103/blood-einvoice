# einvoice

[![Tests](https://github.com/JustAGuy3103/blood-einvoice/actions/workflows/test.yml/badge.svg)](https://github.com/JustAGuy3103/blood-einvoice/actions/workflows/test.yml)

Read and check electronic invoices in [Blood](https://github.com/anomalyco/blood): the European
standard EN 16931 and its German version, XRechnung.

```console
$ einvoice check invoice.xml
invoice.xml: FAILED (UBL, invoice 1234567)
  error   BR-CO-16: Amount due (BT-115) = total with VAT - paid amount + rounding
          declared 4734.75, calculated 4743.75
  error   BR-DE-15: XRechnung needs a buyer reference (BT-10)
          missing
  2 error(s), 0 warning(s)
```

> **This is not a full conformance check.** It covers 46 rules: required information, invoice totals
> and core XRechnung rules. It does not check XML schemas, code lists, IBANs or VAT category rules.
> Before you rely on an invoice legally, use the official
> [KoSIT validator](https://github.com/itplr-kosit/validator). Blood itself is pre-alpha.

## What it reads

| Format | Supported |
|---|---|
| UBL 2.1 Invoice and CreditNote | yes |
| UN/CEFACT Cross Industry Invoice (CII) | yes |
| ZUGFeRD / Factur-X PDF | not yet (the CII XML inside it works) |

## Build and use

Needs Blood 0.0.30 and Clang 16 or newer.

```sh
blood build einvoice_cli.main -o build/einvoice
./build/einvoice check invoice.xml other.xml   # exit code 0: no errors, 1: errors, 2: unreadable file
./build/einvoice check --json invoice.xml      # for scripts
./build/einvoice rules                         # every rule it checks
```

As a library (it needs no file, network or clock access):

```blood
let invoice = einvoice.read(bytes)?
for finding in einvoice.check(invoice) {
    report("${finding.rule}: ${finding.detail}")
}
```

## Changing it

Reading, checking and output do not know about each other, so most updates touch one place:

| To change | Edit |
|---|---|
| Add or change a rule | the matching list in `lib/rules/`, plus a broken invoice in `lib/rules_tests.blood` |
| Support a new XRechnung version | `lib/rules/xrechnung.blood`, starting with `XRECHNUNG_VERSION` |
| Read another field | `lib/model.blood`, then `lib/read_ubl.blood` and `lib/read_cii.blood` |
| Support another XML format | a new `lib/read_*.blood`, plus one case in `lib/read.blood` |
| Change the text or JSON output | `cli/report.blood` |
| Test against newer official invoices | `version` and `folder` in `scripts/official-suite.sh` |
| Release a new version | `version` in both `package.blood` files and in `cli/main.blood`, plus an entry in `CHANGELOG.md` |
| Move to a new Blood version | `toolchain` in `workspace.blood`, then `blood pkg update` and `blood rewrite --to X.Y.Z` |

A rule is one entry:

```blood
required("BR-02", "An invoice needs a number (BT-1)", { i => require_text(i.number) }),
```

## Tests

```sh
blood check && blood lint && blood test
```

Every rule has an invoice that breaks it, and a test fails if a new rule comes without one.

To also run the official XRechnung examples, which must all pass:

```sh
scripts/official-suite.sh
```

GitHub runs all of this on every push and pull request.

## Changes

[CHANGELOG.md](CHANGELOG.md) lists what changed in each version and what does not work.

## License

[MIT](LICENSE)
