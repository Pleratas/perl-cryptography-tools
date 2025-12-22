#!/bin/sh
# No arguments at all: program should die with the "pirmą argumentą" error and 
#a non-zero exit (255).
./otp-encrypt
echo "EXIT:$?"