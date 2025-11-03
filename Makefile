.PHONY: all

all: tikslas.txt tests/diffs/caesar001.diff tests/diffs/caesar002.diff \
	tests/diffs/caesar003.diff tests/diffs/caesar004.diff \
	tests/diffs/caesar005.diff tests/diffs/caesar006.diff \
	tests/diffs/caesar007.diff tests/diffs/caesar008.diff

tikslas.txt: pirmas.txt antras.txt trečias.txt
	cat -n pirmas.txt antras.txt trečias.txt > tikslas.txt

tests/diffs/caesar001.diff: tests/cases/caesar001.sh tests/outputs/caesar001.out caesar
	./tests/cases/caesar001.sh 2>&1 | diff tests/outputs/caesar001.out - > $@
	
tests/diffs/caesar002.diff: tests/cases/caesar002.sh tests/outputs/caesar002.out caesar
	./tests/cases/caesar002.sh 2>&1 | diff tests/outputs/caesar002.out - > $@

tests/diffs/caesar003.diff: tests/cases/caesar003.sh tests/outputs/caesar003.out caesar
	./tests/cases/caesar003.sh 2>&1 | diff tests/outputs/caesar003.out - > $@

tests/diffs/caesar004.diff: tests/cases/caesar004.sh tests/outputs/caesar004.out caesar
	./tests/cases/caesar004.sh 2>&1 | diff tests/outputs/caesar004.out - > $@

tests/diffs/caesar005.diff: tests/cases/caesar005.sh tests/outputs/caesar005.out caesar
	./tests/cases/caesar005.sh 2>&1 | diff tests/outputs/caesar005.out - > $@

tests/diffs/caesar006.diff: tests/cases/caesar006.sh tests/outputs/caesar006.out caesar
	./tests/cases/caesar006.sh 2>&1 | diff tests/outputs/caesar006.out - > $@

tests/diffs/caesar007.diff: tests/cases/caesar007.sh tests/outputs/caesar007.out caesar
	./tests/cases/caesar007.sh 2>&1 | diff tests/outputs/caesar007.out - > $@

tests/diffs/caesar008.diff: tests/cases/caesar008.sh tests/outputs/caesar008.out caesar
	./tests/cases/caesar008.sh 2>&1 | diff tests/outputs/caesar008.out - > $@