#!/bin/sh
# Key as direct text (not a file): should encrypt OK and exit 0.
KEY="XMCKLXMCKL"                 # literal key => goes to the else branch
IN="tests/inputs/06_plain.txt"   # HELLOWORLD

./otp-encrypt "$KEY" "$IN"
echo "EXIT:$?"