#!/bin/bash
for f in input/*.txt; do
    name=$(basename "$f")
    src/wordstat "$f" -n 3 > /tmp/out.txt
    if diff -q /tmp/out.txt "expected/$name" > /dev/null; then
        echo "OK $name"
    else
        echo "NG $name"
    fi
done
src/wordstat "input/case.txt" -n 1 > /tmp/out.txt
if diff -q /tmp/out.txt "expected/case_n1.txt" > /dev/null; then
    echo "OK case_n1.txt"
else
    echo "NG case_n1.txt"
fi
