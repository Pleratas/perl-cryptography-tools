Overview / Apžvalga

EN:
This repository contains three simple cryptography-related programs written in Perl.
All programs operate using standard input/output and are intended for educational purposes.

LT:
Šiame repozitoriume yra trys Perl kalba parašytos su kriptografija susijusios programos.
Visos programos naudoja standartinę įvestį/išvestį ir yra skirtos mokomiesiems tikslams.

--------------------------------------------------------------------------------

Programs / Programos
1. caesar

EN:
This program implements the Caesar cipher. It reads text from standard input, shifts each uppercase letter by a fixed number of positions in the alphabet, and outputs the encrypted text.

Works only with uppercase letters A–Z

Default shift key: 3

A custom shift key can be provided as the first command-line argument

Usage example:

echo "HELLO" | perl caesar
echo "HELLO" | perl caesar 5


LT:
Ši programa įgyvendina Cezario šifrą. Ji nuskaito tekstą iš standartinės įvesties, kiekvieną didžiąją raidę perkelia per nustatytą skaičių pozicijų abėcėlėje ir išveda užšifruotą tekstą.

Veikia tik su didžiosiomis raidėmis A–Z

Numatytoji rakto reikšmė: 3

Pasirinktinis raktas gali būti perduotas kaip pirmasis komandinės eilutės argumentas

Naudojimo pavyzdys:

echo "HELLO" | perl caesar
echo "HELLO" | perl caesar 5

--------------------------------------------------------------------------------

2. otp

EN:
This program implements a simple One-Time Pad (OTP) encryption scheme.
It reads plaintext from standard input and encrypts it using a key read from a file.

Assumes uppercase letters A–Z

Requires an external key file

The same key must be used for decryption

Usage example:

./otp key.txt plaintext.txt > cipher.txt
./otp key.txt < plaintext.txt > cipher.txt


LT:
Ši programa įgyvendina paprastą vienkartinio bloko šifro (One-Time Pad, OTP) algoritmą.
Ji nuskaito tekstą iš standartinės įvesties ir užšifruoja jį naudodama raktą iš failo.

Dirba su didžiosiomis raidėmis A–Z

Reikalingas išorinis rakto failas

Tas pats raktas turi būti naudojamas ir iššifravimui

Naudojimo pavyzdys:

./otp raktas.txt tekstas.txt > sifras.txt
./otp raktas.txt < tekstas.txt > sifras.txt

-------------------------------------------------------------------------------

3. otp-keygen

EN:
This program generates a random key suitable for use with the OTP encryption program.

Generates a key consisting of uppercase letters A–Z

Key length is determined by the input file length

Output is written to standard output or a file

Usage example:

./otp-keygen > key.txt


LT:
Ši programa generuoja atsitiktinį raktą, tinkamą naudoti su OTP šifravimo programa.

Generuojamas raktas iš didžiųjų raidžių A–Z

Rakto ilgis atitinka įvesties failo ilgį

Rezultatas išvedamas į standartinę išvestį arba failą

Naudojimo pavyzdys:

./otp-keygen > key.txt

-------------------------------------------------------------------------------

Requirements / Reikalavimai

EN:

Perl 5

Unix-like environment (Linux, macOS, WSL)

LT:

Perl 5

Unix tipo aplinka (Linux, macOS, WSL)