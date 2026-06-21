# Cryptography Programs in Perl

## Overview

This repository contains simple cryptography-related programs written in Perl.  
The programs operate using standard input/output and were created for educational purposes.

The project was originally developed using SVN and later migrated to Git while preserving the version history.

## Programs

### 1. `caesar`

Implements the Caesar cipher. It reads text from standard input, shifts each uppercase letter by a fixed number of positions in the alphabet, and outputs the encrypted text.

Main characteristics:

- Works with uppercase letters `A-Z`
- Default shift key: `3`
- A custom shift key can be provided as the first command-line argument
- Uses standard input and standard output

Usage examples:

```bash
echo "HELLO" | perl caesar
echo "HELLO" | perl caesar 5
```

The repository also includes symbolic links:

```text
caesar_encrypt -> caesar
caesar_decrypt -> caesar
```

### 2. `otp`

Implements a simple One-Time Pad (OTP) encryption scheme. It reads plaintext from standard input and encrypts it using a key read from a file.

Main characteristics:

- Works with uppercase letters `A-Z`
- Requires an external key file
- The same key must be used for decryption
- Uses standard input and standard output

Usage examples:

```bash
./otp key.txt < plaintext.txt > cipher.txt
./otp key.txt plaintext.txt > cipher.txt
```

### 3. `otp-keygen`

Generates a random key suitable for use with the OTP encryption program.

Main characteristics:

- Generates a key consisting of uppercase letters `A-Z`
- Key length is determined by the input length
- Output is written to standard output or redirected to a file

Usage example:

```bash
./otp-keygen > key.txt
```

## Requirements

- Perl 5
- Unix-like environment, such as Linux, macOS, or WSL

## Version Control

This project was originally maintained in an SVN repository.  
It was later migrated to Git so that the development history could be preserved and shared on GitHub.

## Notes

This repository was created as part of university programming coursework. It demonstrates command-line tool development, basic cryptography concepts, testing, documentation, and version control workflow.
