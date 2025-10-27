.PHONY: all

all: tikslas.txt tests/diffs/caesar001.diff

tikslas.txt: pirmas.txt antras.txt trečias.txt
	cat -n pirmas.txt antras.txt trečias.txt > tikslas.txt

tests/diffs/caesar001.diff: tests/cases/caesar001.sh tests/outputs/caesar001.out caesar
	./tests/cases/caesar001.sh 2>&1 | diff -q tests/outputs/caesar001.out - > $@