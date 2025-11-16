#!/bin/sh
# Read message from STDIN via "-" and trigger invalid-symbol WARNING.

cp tests/inputs/09_key.txt "tests/temp/09_key-$$.txt"

KEY="tests/temp/09_key-$$.txt"

# Message has an invalid '!' in position 3
echo "AB!CD" | ./otp-encrypt "$KEY" -
echo "EXIT:$?"