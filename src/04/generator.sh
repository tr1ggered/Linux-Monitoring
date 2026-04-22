#!/bin/bash

random_ip() {
    echo "$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
}

random_from_array() {
    local arr=("$@")
    echo "${arr[$RANDOM % ${#arr[@]}]}"
}

# Формат времени nginx: [12/Dec/2012:12:12:12 +0000]
format_time() {
    local epoch="$1"
    date -u -d "@$epoch" '+[%d/%b/%Y:%H:%M:%S +0000]'
}

generate_day_log() {
    local day_offset="$1"
    local log_file="$2"

    local base_date
    base_date=$(date -d "today - $day_offset day" '+%Y-%m-%d')

    local start_epoch
    start_epoch=$(date -d "$base_date 00:00:00" +%s)

    local records=$((RANDOM%901 + 100))  # 100..1000
    local current_epoch="$start_epoch"

    : > "$log_file"

    for ((i=0; i<records; i++)); do
        # шаг 1..120 секунд, чтобы время шло по возрастанию
        step=$((RANDOM%120 + 1))
        current_epoch=$((current_epoch + step))

        ip=$(random_ip)
        time_str=$(format_time "$current_epoch")
        method=$(random_from_array "${METHODS[@]}")
        url=$(random_from_array "${URLS[@]}")
        code=$(random_from_array "${CODES[@]}")
        bytes=$((RANDOM%5000 + 200))
        referer=$(random_from_array "${REFERERS[@]}")
        agent=$(random_from_array "${AGENTS[@]}")

        echo "$ip - - $time_str \"$method $url HTTP/1.1\" $code $bytes \"$referer\" \"$agent\"" >> "$log_file"
    done
}

generate_all_logs() {
    local dir="$1"

    for day in {0..4}; do
        generate_day_log "$day" "$dir/nginx_log_day_$day.log"
    done
}
