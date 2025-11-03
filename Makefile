
TEST_DIR = tests
DIFF_DIR = ${TEST_DIR}/diffs
OUT_DIR = ${TEST_DIR}/outputs
CASE_DIR = ${TEST_DIR}/cases
TEST_CASES = $(wildcard ${CASE_DIR}/*.sh)
DIFF_FILES = ${TEST_CASES:${CASE_DIR}/%.sh=${DIFF_DIR}/%.diff}

.PHONY: all

all: ${DIFF_FILES}

${DIFF_DIR}/${APP}%.diff: ${CASE_DIR}/%.sh ${OUT_DIR}/%.out
	./$< 2>&1 | diff $(word 2, $^) - > $@ || \
	(echo Test $* Failed:; cat $@)

clean:
		rm -f ${DIFF_FILES}

# $@ - tikslas, $< 1-as prerekvizitas, $^ - visi prerekvizitai, $* - kintanti vardo dalis