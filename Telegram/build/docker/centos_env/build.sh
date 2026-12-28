#!/bin/bash
set -e

cd Telegram
./configure.sh "$@"
# Let ninja report every failing translation unit in one run instead of
# stopping at the first; the exit status still fails. Set KEEP_GOING to an
# empty value to stop at the first failure.
: "${KEEP_GOING=1}"
cmake --build ../out --config "${CONFIG:-Release}" ${KEEP_GOING:+-- -k 0}
