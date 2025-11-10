#!/bin/sh
# Reusing a marked key for ENCRYPT: ERROR (exit 3).
# Key is already marked in the fixture file; no need to copy.
KEY="tests/inputs/05_key_marked.txt"
IN="tests/inputs/05_msg.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"