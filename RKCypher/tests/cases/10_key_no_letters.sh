#!/bin/sh
# Key file contains no A–Z letters after normalization.
# Program should die with the "Raktas po normalizavimo..." error, exit 255.

KEY="tests/inputs/10_key_no_letters.txt"
IN="tests/inputs/10_plain.txt"

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"