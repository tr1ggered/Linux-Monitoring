#!/bin/bash

LOG_FILE="creation.log"

log_entry() {
    local path="$1"
    local size="$2"

    echo "----------------------------------------" >> "$LOG_FILE"
    echo "Path: $path" >> "$LOG_FILE"
    echo "Date: $(date '+%d.%m.%Y %H:%M:%S')" >> "$LOG_FILE"
    echo "Size: $size" >> "$LOG_FILE"
}
