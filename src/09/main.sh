#!/bin/bash

# Запускает генерацию метрик в бесконечном цикле.
# Обновление не чаще чем раз в 3 секунды (требование задания).
# Страница отдаётся nginx по пути /metrics.
#
# Использование:
#   sudo ./main.sh            — запустить в фоне (через systemd или вручную)
#   sudo ./main.sh --once     — разовый запуск (для cron)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_FILE="/var/www/html/metrics"
INTERVAL=3  # секунды между обновлениями

# Проверка прав (нужны для записи в /var/www/html)
if [ ! -w "$(dirname "$OUTPUT_FILE")" ]; then
    echo "Ошибка: нет прав на запись в $(dirname "$OUTPUT_FILE")"
    echo "Запустите скрипт через sudo или настройте права директории."
    exit 1
fi

# Разовый запуск (для cron)
if [ "${1:-}" = "--once" ]; then
    bash "$SCRIPT_DIR/generate_metrics.sh" "$OUTPUT_FILE"
    exit 0
fi

# Бесконечный цикл
echo "Запуск сбора метрик. Интервал обновления: ${INTERVAL}с"
echo "Файл метрик: $OUTPUT_FILE"
echo "Остановка: Ctrl+C или kill $$"

while true; do
    bash "$SCRIPT_DIR/generate_metrics.sh" "$OUTPUT_FILE"
    sleep "$INTERVAL"
done
