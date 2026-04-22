#!/bin/bash

source check_input.sh
source remove_log.sh
source remove_time.sh
source remove_mask.sh

LOG_FILE="../02/creation_log.txt"

check_input "$1"

case "$1" in
    1) remove_by_log "$LOG_FILE" ;;
    2) remove_by_time "$LOG_FILE" ;;
    3) remove_by_mask "$LOG_FILE" ;;
esac
