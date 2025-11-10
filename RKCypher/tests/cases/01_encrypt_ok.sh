#!/bin/sh
# Basic encryption: OK path (exit 0)
cp tests/inputs/01_key.txt "tests/temp/01_key-$$.txt"

KEY="tests/temp/01_key-$$.txt"
IN="tests/inputs/01_plain.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"