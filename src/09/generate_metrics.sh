#!/bin/bash

# Скрипт-оркестратор:
# собирает метрики и генерирует страницу для Prometheus

OUTPUT_FILE="$1"

if [ -z "$OUTPUT_FILE" ]; then
    echo "Usage: $0 <output_file>"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Подключаем функции сбора метрик
source "$SCRIPT_DIR/metrics.sh"

# Подключаем генератор страницы
source "$SCRIPT_DIR/page_generator.sh"

# Сбор метрик
collect_cpu
collect_memory
collect_disk

# Генерация страницы метрик
bash "$SCRIPT_DIR/page_generator.sh" "$OUTPUT_FILE"
