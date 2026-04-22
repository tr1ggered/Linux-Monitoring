#!/bin/bash

remove_by_log() {
    local log_file="$1"

    if [ ! -f "$log_file" ]; then
        echo "Лог файл не найден"
        exit 1
    fi

    echo "Удаление по логу..."

    while read -r line
    do
        # берём последний “похожий на путь” элемент строки
        path=$(echo "$line" | awk '{for(i=1;i<=NF;i++) if ($i ~ /^\//) print $i}')

        if [ -n "$path" ] && [ -e "$path" ]; then
            rm -rf "$path"
        fi

    done < "$log_file"

    echo "Удаление по логу завершено"
}
