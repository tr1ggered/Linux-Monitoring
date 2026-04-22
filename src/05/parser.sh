#!/bin/bash

parse_logs() {
    local mode="$1"
    local dir="$2"
    local out_file

    case "$mode" in
        1)
            out_file="result_sorted_by_code.txt"
            awk '
            {
		match($0, /" [0-9]{3} /)
    		code = substr($0, RSTART+2, 3)
    		print code "|" $0
            }' "$dir"/*.log | sort -n | cut -d'|' -f2- > "$out_file"
            ;;
        2)
            out_file="result_unique_ip.txt"
            awk '{print $1}' "$dir"/*.log | sort -u > "$out_file"
            ;;
        3)
            out_file="result_errors.txt"
            awk '$9 ~ /^[45]/ {print}' "$dir"/*.log > "$out_file"
            ;;
        4)
            out_file="result_error_ip.txt"
            awk '$9 ~ /^[45]/ {print $1}' "$dir"/*.log | sort -u > "$out_file"
            ;;
    esac

    echo "Результат сохранён в файл: $out_file"
}
