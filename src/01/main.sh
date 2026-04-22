#!/bin/bash

set -e

source validator.sh
source generator.sh

validate_inputs "$@"

ABS_PATH="$1"
DIRS_COUNT="$2"
DIR_CHARS="$3"
FILES_COUNT="$4"
FILE_CHARS="$5"
FILE_SIZE="$6"

SIZE_NUM=${FILE_SIZE%kb}

create_structure "$ABS_PATH" "$DIRS_COUNT" "$DIR_CHARS" "$FILES_COUNT" "$FILE_CHARS" "$SIZE_NUM"
