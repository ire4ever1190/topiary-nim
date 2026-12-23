#!/bin/bash
#
# Runs topiary against everything in tests/ to check the *.nim produces *.expected.nim.
# Very reminiscent of the blackbox testing I did in Uni lol
set -e

export PAGER=cat
for test in $(ls tests/); do
    if [ -f tests/$test/same.nim ]; then # File just expects to be the same
         cat tests/$test/same.nim | topiary format --check --language nim
    else
        delta tests/$test/output.nim <(cat tests/$test/input.nim | topiary format --language nim)
    fi
done
