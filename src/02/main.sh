#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/validator.sh"
source "$SCRIPT_DIR/generator.sh"
source "$SCRIPT_DIR/logger.sh"

# Проверка параметров
validate_inputs "$@"

DIR_CHARS="$1"
FILE_CHARS="$2"
FILE_SIZE="$3"

# Инициализация лог-файла
init_log

# Фиксируем время начала
start_time=$(date '+%H:%M:%S')
start_sec=$(date +%s)

echo "Запуск генерации..."
echo "Параметры: папки='$DIR_CHARS'  файлы='$FILE_CHARS'  размер='$FILE_SIZE'"

# Основная генерация
run_generation "$DIR_CHARS" "$FILE_CHARS" "$FILE_SIZE"

# Фиксируем время окончания
end_time=$(date '+%H:%M:%S')
end_sec=$(date +%s)
elapsed=$(( end_sec - start_sec ))

# Выводим время на экран
echo ""
echo "Начало:       $start_time"
echo "Конец:        $end_time"
echo "Длительность: ${elapsed} сек"

# Пишем время в лог
log_timing "$start_time" "$end_time" "$elapsed"

echo "Лог сохранён: $SCRIPT_DIR/$LOG_FILE"
