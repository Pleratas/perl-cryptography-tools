#!/bin/sh
# Key shorter than message: ERROR (exit 2).
cp tests/inputs/03_key_short.txt "tests/temp/03_key_short-$$.txt"

KEY="tests/temp/03_key_short-$$.txt"
IN="tests/inputs/03_msg.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"