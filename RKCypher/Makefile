
TEST_DIR = tests
DIFF_DIR = ${TEST_DIR}/diffs
OUT_DIR = ${TEST_DIR}/outputs
CASE_DIR = ${TEST_DIR}/cases
TEST_CASES = $(wildcard ${CASE_DIR}/*.sh)
DIFF_FILES = ${TEST_CASES:${CASE_DIR}/%.sh=${DIFF_DIR}/%.diff}

.PHONY: all

all: ${DIFF_FILES}

${DIFF_DIR}/${APP}%.diff: ${CASE_DIR}/%.sh ${OUT_DIR}/%.out
	@echo -n $*:
	@(./$< 2>&1 | diff $(word 2, $^) - > $@ && echo OK) || \
	(echo Failed:; cat $@)

clean:
		rm -f ${DIFF_FILES}
		rm -f tests/temp/*.txt

.PHONY: listdiff check tests

listdiff:
		@find ${DIFF_DIR} -name '*.diff' -size +0 | sort

check tests : ${DIFF_FILES}

# $@ - tikslas, $< 1-as prerekvizitas, $^ - visi prerekvizitai, $* - kintanti vardo dalis