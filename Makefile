.PHONY: all

all: tests/diffs/caesar001.diff tests/diffs/caesar002.diff \
	tests/diffs/caesar003.diff tests/diffs/caesar004.diff \
	tests/diffs/caesar005.diff tests/diffs/caesar006.diff \
	tests/diffs/caesar007.diff tests/diffs/caesar008.diff

tests/diffs/caesar%.diff: tests/cases/caesar%.sh tests/outputs/caesar%.out caesar
	./$< 2>&1 | diff $(word 2, $^) - > $@

#$@ - tikslas, $< 1-as prerekvizitas, $^ - visi prerekvizitai, $* - kintanti vardo dalis