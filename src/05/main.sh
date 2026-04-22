#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$SCRIPT_DIR/../04/logs"

source "$SCRIPT_DIR/validator.sh"
source "$SCRIPT_DIR/parser.sh"

validate_input "$1"
validate_logs "$LOG_DIR"

parse_logs "$1" "$LOG_DIR"
