#!/bin/sh
# Basic decryption: OK path (exit 0)
cp tests/inputs/02_key.txt "tests/temp/02_key-$$.txt"

KEY="tests/temp/02_key-$$.txt"
IN="tests/inputs/02_cipher.txt"

./otp-decrypt "$KEY" "$IN"
echo "EXIT:$?"