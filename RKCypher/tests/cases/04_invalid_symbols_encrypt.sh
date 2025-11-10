#!/bin/sh
# Invalid symbols in input: WARNINGs + ciphertext (exit 1).
cp tests/inputs/04_key.txt "tests/temp/04_key-$$.txt"

KEY="tests/temp/04_key-$$.txt"
IN="tests/inputs/04_msg.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"