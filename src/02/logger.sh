#!/bin/bash

export LOG_FILE="creation_log.txt"

# Инициализация лог-файла
init_log() {
    > "$LOG_FILE"
    echo "=== Лог создания файлов и папок ===" >> "$LOG_FILE"
    echo "Дата запуска: $(date '+%d.%m.%Y %H:%M:%S')" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
}

# Логирование директории: путь + дата создания
log_dir() {
    local path="$1"
    echo "DIR  | $(date '+%d.%m.%Y %H:%M:%S') | $path" >> "$LOG_FILE"
}

# Логирование файла: путь + дата создания + размер
log_file() {
    local path="$1"
    local size
    size=$(du -h "$path" 2>/dev/null | cut -f1)
    echo "FILE | $(date '+%d.%m.%Y %H:%M:%S') | $path | $size" >> "$LOG_FILE"
}

# Запись итоговой статистики времени в лог
log_timing() {
    local start="$1"
    local end="$2"
    local elapsed="$3"
    echo "" >> "$LOG_FILE"
    echo "=== Время работы ===" >> "$LOG_FILE"
    echo "Начало:    $start" >> "$LOG_FILE"
    echo "Конец:     $end" >> "$LOG_FILE"
    echo "Длительность: ${elapsed} сек" >> "$LOG_FILE"
}
