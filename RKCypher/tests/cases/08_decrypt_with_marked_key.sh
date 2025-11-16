#!/bin/sh
# Decrypt using a key file that is already marked as used.
# Should NOT fail (allowed for decrypt), exit 0.

KEY="tests/inputs/05_key_marked.txt"     # same format as in test 05
IN="tests/inputs/08_cipher.txt"

./otp-decrypt "$KEY" "$IN"
echo "EXIT:$?"