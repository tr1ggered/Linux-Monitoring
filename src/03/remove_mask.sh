#!/bin/bash

remove_by_mask() {
    local log_file="$1"

    if [ ! -f "$log_file" ]; then
        echo "Лог файл не найден"
        exit 1
    fi

    read -p "Введите маску (например azaz_090426): " mask

    if [[ ! "$mask" =~ ^[a-zA-Z]+_[0-9]{6}$ ]]; then
        echo "Неверная маска"
        exit 1
    fi

    while IFS='|' read -r datetime path size
    do
        path=$(echo "$path" | xargs)

        if [[ "$path" == *"$mask"* ]]; then
            rm -rf "$path" 2>/dev/null
        fi

    done < "$log_file"

    echo "Удаление по маске завершено"
}
