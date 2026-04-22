#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/validator.sh"
source "$(dirname "${BASH_SOURCE[0]}")/logger.sh"

# Генерирует уникальное имя из заданных символов.
# Правила:
#   - только символы из параметра, порядок сохраняется
#   - длина части с буквами — минимум 5 символов
#   - имя наращивается повторением символов в том же порядке
#   - к имени добавляется суффикс _DDMMYY
#   - уникальность обеспечивается увеличением длины на каждой итерации
#
# Аргументы: $1 — строка символов, $2 — порядковый номер (для уникальности)
generate_name() {
    local chars="$1"
    local index="$2"
    local date_part
    date_part=$(date '+%d%m%y')

    # Минимальная длина 5, затем наращиваем на index символов
    local target_len=$((5 + index))
    local base=""
    local char_len="${#chars}"
    local i=0

    while [ "${#base}" -lt "$target_len" ]; do
        base+="${chars:$((i % char_len)):1}"
        ((i++))
    done

    echo "${base}_${date_part}"
}

# Проверяет свободное место через df -h /
# Останавливает скрипт если осталось <= 1 GB
check_free_space() {
    local free_str
    free_str=$(df -h / | awk 'NR==2 {print $4}')

    # Извлекаем число и единицу
    local value unit
    value=$(echo "$free_str" | grep -oP '^[0-9]+(\.[0-9]+)?')
    unit=$(echo "$free_str" | grep -oP '[A-Za-z]+$')

    local free_gb
    case "$unit" in
        T|t) free_gb=$(echo "$value * 1024"   | bc) ;;
        G|g) free_gb="$value" ;;
        M|m) free_gb=$(echo "scale=4; $value / 1024" | bc) ;;
        K|k) free_gb=$(echo "scale=6; $value / 1048576" | bc) ;;
        *)   free_gb=0 ;;
    esac

    local too_low
    too_low=$(echo "$free_gb <= 1" | bc -l)
    if [ "$too_low" -eq 1 ]; then
        echo "Осталось менее 1 GB свободного места ($free_str). Остановка."
        return 1
    fi
    return 0
}

# Основная функция генерации папок и файлов
run_generation() {
    local dir_chars="$1"
    local file_chars="$2"
    local size_param="$3"

    local file_name_chars file_ext size_mb
    IFS='.' read -r file_name_chars file_ext <<< "$file_chars"
    size_mb="${size_param%Mb}"

    local max_dirs=100
    local dir_index=0

    for ((d = 0; d < max_dirs; d++)); do
        # Проверка места перед созданием папки
        if ! check_free_space; then
            return
        fi

        local base_path
        base_path=$(random_path)

        # Уникальное имя папки: длина растёт с каждой итерацией
        local folder_name
        folder_name=$(generate_name "$dir_chars" "$dir_index")
        ((dir_index++))

        local full_dir="${base_path}/${folder_name}"

        # Если папка уже существует (маловероятно, но возможно) — пропустить
        if [ -d "$full_dir" ]; then
            folder_name=$(generate_name "$dir_chars" "$dir_index")
            ((dir_index++))
            full_dir="${base_path}/${folder_name}"
        fi

        mkdir -p "$full_dir" 2>/dev/null || continue
        log_dir "$full_dir"

        # Случайное количество файлов в папке: 1-20
        local files_count=$(( RANDOM % 20 + 1 ))
        local file_index=0

        for ((f = 0; f < files_count; f++)); do
            # Проверка места перед созданием каждого файла
            if ! check_free_space; then
                return
            fi

            local file_base
            file_base=$(generate_name "$file_name_chars" "$file_index")
            ((file_index++))

            local file_path="${full_dir}/${file_base}.${file_ext}"

            dd if=/dev/zero of="$file_path" bs=1M count="$size_mb" status=none 2>/dev/null
            log_file "$file_path"
        done
    done
}
