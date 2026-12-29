#!/bin/sh
# all the tests, or those of the files that are named:   sh tests/run.sh tests/fields.nili
cd "$(dirname "$0")/.." || exit 1
[ $# -gt 0 ] || set -- tests/*.nili
failed=0
for file in "$@"; do
    echo "$file"
    nili test "$file" || failed=1
done
exit $failed
