#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"

source "$SCRIPT_DIR/validator.sh"
source "$SCRIPT_DIR/data.sh"
source "$SCRIPT_DIR/generator.sh"

validate_env
prepare_logs_dir "$LOG_DIR"

generate_all_logs "$LOG_DIR"

echo "Готово. Логи созданы в: $LOG_DIR"
