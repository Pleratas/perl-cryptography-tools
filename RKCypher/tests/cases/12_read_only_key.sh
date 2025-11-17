#!/bin/sh
# read only key

KEY="tests/inputs/11_key.txt"
chmod 400 "$KEY"
IN="tests/inputs/11_plain.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"
chmod 644 "$KEY"