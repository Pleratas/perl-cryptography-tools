#!/bin/sh
# Test to make sure that the programs prints an error when 
#a file couldn't be opened.

KEY="tests/inputs/11_key.txt"
chmod 000 "$KEY"
IN="tests/inputs/11_plain.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"
chmod 644 "$KEY"