#!/bin/bash

source logger.sh

generate_name() {
    local chars="$1"
    local date_part
    date_part=$(date '+%d%m%y')

    local name=""
    local min_len=4

    # Гарантируем использование всех букв по порядку
    for ((i=0; i<${#chars}; i++)); do
        name+=${chars:i:1}
    done

    # Наращиваем длину >= 4, сохраняя порядок
    local idx=0
    while [ "${#name}" -lt "$min_len" ]; do
        name+=${chars:idx:1}
        ((idx++))
        if [ $idx -ge ${#chars} ]; then
            idx=0
        fi
    done

    echo "${name}_${date_part}"
}

check_free_space() {
    FREE=$(df / | awk 'NR==2 {print $4}')
    if [ "$FREE" -lt $((1024*1024)) ]; then
        echo "Stopped: less than 1GB free space" >> creation.log
        exit 1
    fi
}

create_structure() {
    local base_path="$1"
    local dirs="$2"
    local dir_chars="$3"
    local files="$4"
    local file_chars="$5"
    local size_kb="$6"

    IFS='.' read -r file_name_chars file_ext <<< "$file_chars"

    for ((i=1; i<=dirs; i++)); do
        check_free_space

        dir_name="$(generate_name "$dir_chars")_$i"
        dir_path="$base_path/$dir_name"

        mkdir -p "$dir_path"
        log_entry "$dir_path" "DIR"

        for ((j=1; j<=files; j++)); do
            check_free_space

            file_base="$(generate_name "$file_name_chars")_$j"
            file_path="$dir_path/$file_base.$file_ext"

            dd if=/dev/zero of="$file_path" bs=1K count="$size_kb" status=none
            log_entry "$file_path" "$size_kb KB"
        done
    done
}
