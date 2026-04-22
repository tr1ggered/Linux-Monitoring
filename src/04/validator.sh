#!/bin/bash

validate_env() {
    # Проверка, что есть нужные утилиты (Ubuntu 20.04)
    for cmd in date awk shuf; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            echo "Ошибка: не найдена утилита '$cmd'"
            exit 1
        fi
    done
}

prepare_logs_dir() {
    local dir="$1"
    mkdir -p "$dir"
}
