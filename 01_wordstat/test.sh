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
src/wordstat > /dev/null 2> /tmp/err.txt
code=$?
if [ $code -eq 1 ] && diff -q /tmp/err.txt "expected/T5_err.txt" > /dev/null; then
    echo "OK T5"
else
    echo "NG T5"
fi
src/wordstat nofile.txt > /dev/null 2> /tmp/err.txt
code=$?
if [ $code -eq 1 ] && diff -q /tmp/err.txt "expected/T6_err.txt" > /dev/null; then
    echo "OK T6"
else
    echo "NG T6"
fi
src/wordstat input/sample.txt -n 0 > /dev/null 2> /tmp/err.txt
code=$?
if [ $code -eq 1 ] && diff -q /tmp/err.txt "expected/T7_err.txt" > /dev/null; then
    echo "OK T7"
else
    echo "NG T7"
fi