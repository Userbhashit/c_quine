#!/bin/zsh

gcc quine.c -o quine

./quine > output.c

if diff quine.c output.c > /dev/null; then
    echo "Success!"
    rm quine output.c
    exit 0
else
    echo "Failure :("
    diff -u quine.c output.c
    exit 1
fi
