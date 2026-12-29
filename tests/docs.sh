#!/bin/sh
# builds the nili code in README.md and docs/, and runs it for a few frames without a window.  sh tests/docs.sh
cd "$(dirname "$0")/.." || exit 1
rm -f docs_test_*.nili
# a block with its own main is a program, the others become functions of one that have something for each name they use
awk '
    /^```nili$/ { inside = 1; body = ""; whole = 0; at = FILENAME " line " FNR; next }
    /^```$/ && inside {
        inside = 0
        n++
        if (whole) {
            out = "docs_test_" n ".nili"
            printf "// %s\n%s", at, body > out
            close(out)
        } else {
            calls = calls "    show(\"" at "\", piece_" n ");\n"
            pieces = pieces "\n// " at "\nfunc piece_" n "(ui: &mut sealkit.Ui) {\n    mut saves = 0;\n    mut open = true;\n    mut on = false;\n    mut picked = 0;\n    mut count = 3;\n    mut value = 2.5;\n    mut price = (20.0, 60.0);\n    mut name = String.from(\"Nili\");\n    mut text = String.from(\"func main() {}\");\n    mut many: Vec[int] = Vec.new();\n    mut labels: Vec[String] = Vec.new();\n    mut day = sealkit.today();\n    mut clock = sealkit.Clock {};\n    mut color = sealkit.rgb(0x336699);\n    mut table = sealkit.table();\n    mut notes = Vec.from([Note { id: 1, text: String.from(\"one\") }, Note { id: 2, text: String.from(\"two\") }]);\n    for _ in 0..5 {\n        ui.frame();\n" body "    }\n}\n"
        }
        next
    }
    inside { body = body $0 "\n"; if ($0 ~ /^func main/) whole = 1 }
    END {
        print "import sealkit;\n\nstruct Note {\n    id: int,\n    text: String,\n}\n" pieces > "docs_test_all.nili"
        print "func show(at: str, piece: func(&mut sealkit.Ui)) {\n    print(at);\n    mut ui = sealkit.headless();\n    piece(&mut ui);\n}\n\nfunc main() {\n" calls "}" > "docs_test_all.nili"
    }
' README.md docs/*.md
failed=0
quietly() { said=$("$@" 2>&1) || { echo "$said" | grep -v "^warning" | grep -A 3 "error\|panic\|FAIL\|^README\|^docs/"; failed=1; }; }
quietly nili run docs_test_all.nili
for file in docs_test_[0-9]*.nili; do
    quietly nili check "$file"
    if grep -q "^func test_" "$file"; then quietly nili test "$file"; fi
done
[ $failed = 0 ] && echo "the code in the docs works"
rm -f docs_test_*.nili
exit $failed
