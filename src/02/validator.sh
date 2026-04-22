#!/bin/bash

validate_inputs() {
    if [ "$#" -ne 3 ]; then
        echo "Ошибка: нужно 3 параметра: <dir_chars> <file_chars> <sizeMb>"
        echo "Пример: ./main.sh az az.az 4Mb"
        exit 1
    fi

    local dir_chars="$1"
    local file_chars="$2"
    local file_size="$3"

    # Параметр 1: только строчные буквы, 1-7 символов
    if ! [[ "$dir_chars" =~ ^[a-z]{1,7}$ ]]; then
        echo "Ошибка: символы папок — только строчные буквы a-z, от 1 до 7"
        exit 1
    fi

    # Параметр 2: формат name.ext, имя 1-7 букв, расширение 1-3 буквы
    if ! [[ "$file_chars" =~ ^[a-z]{1,7}\.[a-z]{1,3}$ ]]; then
        echo "Ошибка: параметр 2 должен быть в формате name.ext (имя: 1-7 букв, расширение: 1-3 буквы)"
        exit 1
    fi

    # Параметр 3: формат NMb, значение 1-100
    if ! [[ "$file_size" =~ ^[0-9]+Mb$ ]]; then
        echo "Ошибка: размер файла должен быть в формате NMb, например 4Mb"
        exit 1
    fi

    local size_num="${file_size%Mb}"
    if [ "$size_num" -le 0 ] || [ "$size_num" -gt 100 ]; then
        echo "Ошибка: размер файла должен быть от 1 до 100 Mb"
        exit 1
    fi
}

# Возвращает случайный базовый путь из безопасных директорий
# Исключены пути содержащие bin или sbin
random_path() {
    local safe_paths=(
        "/home"
        "/tmp"
        "/var/tmp"
        "/opt"
        "/srv"
        "/media"
    )

    local available=()
    for p in "${safe_paths[@]}"; do
        if [ -d "$p" ] && [ -w "$p" ]; then
            available+=("$p")
        fi
    done

    if [ "${#available[@]}" -eq 0 ]; then
        echo "/tmp"
        return
    fi

    echo "${available[$((RANDOM % ${#available[@]}))]}"
}
