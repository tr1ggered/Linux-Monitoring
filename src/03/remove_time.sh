#!/bin/bash

remove_by_time() {
    local log_file="$1"

    if [ ! -f "$log_file" ]; then
        echo "Лог файл не найден"
        exit 1
    fi

    read -p "Введите начало (YYYY-MM-DD HH:MM): " start
    read -p "Введите конец (YYYY-MM-DD HH:MM): " end

    start_ts=$(date -d "$start" +%s 2>/dev/null)
    end_ts=$(date -d "$end" +%s 2>/dev/null)

    if [ -z "$start_ts" ] || [ -z "$end_ts" ]; then
        echo "Неверный формат даты"
        exit 1
    fi

    while IFS='|' read -r datetime path size
    do
        log_time=$(echo "$datetime" | xargs)
        log_ts=$(date -d "$log_time" +%s 2>/dev/null)

        if [ "$log_ts" -ge "$start_ts" ] && [ "$log_ts" -le "$end_ts" ]; then
            path=$(echo "$path" | xargs)
            rm -rf "$path" 2>/dev/null
        fi

    done < "$log_file"

    echo "Удаление по времени завершено"
}
