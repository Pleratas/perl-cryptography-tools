
TEST_DIR = tests
DIFF_DIR = ${TEST_DIR}/diffs
OUT_DIR = ${TEST_DIR}/outputs
CASE_DIR = ${TEST_DIR}/cases
APP = caesar
DIFF_FILES = \
	${DIFF_DIR}/${APP}001.diff \
	${DIFF_DIR}/${APP}002.diff \
	${DIFF_DIR}/${APP}003.diff \
	${DIFF_DIR}/${APP}004.diff \
	${DIFF_DIR}/${APP}005.diff \
	${DIFF_DIR}/${APP}006.diff \
	${DIFF_DIR}/${APP}007.diff \
	${DIFF_DIR}/${APP}008.diff \

.PHONY: all

all: ${DIFF_FILES}

${DIFF_DIR}/${APP}%.diff: ${CASE_DIR}/${APP}%.sh ${OUT_DIR}/${APP}%.out ${APP}
	./$< 2>&1 | diff $(word 2, $^) - > $@

clean:
		rm -f ${DIFF_FILES}

#$@ - tikslas, $< 1-as prerekvizitas, $^ - visi prerekvizitai, $* - kintanti vardo dalis