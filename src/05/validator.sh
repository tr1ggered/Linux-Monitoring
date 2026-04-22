#!/bin/bash

validate_input() {
    if [ $# -ne 1 ]; then
        echo "Ошибка: нужно указать один параметр (1-4)"
        exit 1
    fi

    if [[ ! "$1" =~ ^[1-4]$ ]]; then
        echo "Ошибка: параметр должен быть 1, 2, 3 или 4"
        exit 1
    fi
}

validate_logs() {
    local dir="$1"

    if [ ! -d "$dir" ]; then
        echo "Ошибка: папка с логами не найдена: $dir"
        exit 1
    fi

    if ! ls "$dir"/*.log >/dev/null 2>&1; then
        echo "Ошибка: лог-файлы не найдены в $dir"
        exit 1
    fi
}
