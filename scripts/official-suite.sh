#!/bin/sh
# Checks every invoice of the official XRechnung test suite. All of them are valid, so all must pass.
# Usage: scripts/official-suite.sh   (after building build/einvoice)
set -eu

# To test against a newer XRechnung release, change this tag:
# https://github.com/itplr-kosit/xrechnung-testsuite/releases
version=v2026-08-31
# Where that release keeps its XRechnung 3 invoices. Newer releases may use src/3/test.
folder=src/test

cd "$(dirname "$0")/.."
suite="build/xrechnung-testsuite-$version"
if [ ! -d "$suite" ]; then
    git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$version" \
        https://github.com/itplr-kosit/xrechnung-testsuite "$suite"
fi

total=$(find "$suite/$folder" -name '*.xml' | wc -l)
if [ "$total" -eq 0 ]; then
    echo "no invoices found in $suite/$folder" >&2
    exit 1
fi
find "$suite/$folder" -name '*.xml' -exec ./build/einvoice check {} +
echo "All $total official invoices passed."
