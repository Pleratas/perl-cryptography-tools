
TEST_DIR = tests
DIFF_DIR = ${TEST_DIR}/diffs
OUT_DIR = ${TEST_DIR}/outputs
CASE_DIR = ${TEST_DIR}/cases
APP = caesar
TEST_CASES = $(wildcard ${CASE_DIR}/*.sh)

DIFF_FILES = ${TEST_CASES:${CASE_DIR}/%.sh=${DIFF_DIR}/%.diff}

.PHONY: all

all: ${DIFF_FILES}
	echo ${DIFF_FILES}

${DIFF_DIR}/${APP}%.diff: ${CASE_DIR}/${APP}%.sh ${OUT_DIR}/${APP}%.out ${APP}
	./$< 2>&1 | diff $(word 2, $^) - > $@

clean:
		rm -f ${DIFF_FILES}

#$@ - tikslas, $< 1-as prerekvizitas, $^ - visi prerekvizitai, $* - kintanti vardo dalis