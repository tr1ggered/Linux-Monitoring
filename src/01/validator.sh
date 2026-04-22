#!/bin/bash

validate_inputs() {
    if [ "$#" -ne 6 ]; then
        echo "Ошибка: нужно 6 параметров"
        exit 1
    fi

    ABS_PATH="$1"
    DIRS_COUNT="$2"
    DIR_CHARS="$3"
    FILES_COUNT="$4"
    FILE_CHARS="$5"
    FILE_SIZE="$6"

    # 1. Абсолютный путь
    if [[ ! "$ABS_PATH" =~ ^/ ]]; then
        echo "Ошибка: путь должен быть абсолютным"
        exit 1
    fi

    if [ ! -d "$ABS_PATH" ]; then
        echo "Ошибка: путь не существует"
        exit 1
    fi

    # 2. Количество папок
    if ! [[ "$DIRS_COUNT" =~ ^[0-9]+$ ]]; then
        echo "Ошибка: количество папок — число"
        exit 1
    fi

    # 3. Символы для папок (до 7 букв)
    if ! [[ "$DIR_CHARS" =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Ошибка: символы папок — до 7 букв"
        exit 1
    fi

    # 4. Количество файлов
    if ! [[ "$FILES_COUNT" =~ ^[0-9]+$ ]]; then
        echo "Ошибка: количество файлов — число"
        exit 1
    fi

    # 5. Формат имени файла
    if ! [[ "$FILE_CHARS" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
        echo "Ошибка: формат имени файла 'name.ext'"
        exit 1
    fi

    # 6. Размер файла
    if ! [[ "$FILE_SIZE" =~ ^[0-9]+kb$ ]]; then
        echo "Ошибка: размер в формате 10kb"
        exit 1
    fi

    SIZE_NUM=${FILE_SIZE%kb}
    if [ "$SIZE_NUM" -gt 100 ]; then
        echo "Ошибка: размер файла > 100kb"
        exit 1
    fi
}
