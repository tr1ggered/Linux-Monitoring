#!/bin/bash

# Сбор метрик CPU, RAM и диска из /proc и df.
# Возвращает переменные через глобальные переменные.

collect_cpu() {
    # Читаем две строки /proc/stat с паузой для вычисления процента загрузки
    local line1 line2
    read -r line1 < /proc/stat
    sleep 1
    read -r line2 < /proc/stat

    # Поля: user nice system idle iowait irq softirq steal guest guest_nice
    local cpu1=($line1)
    local cpu2=($line2)

    local idle1=${cpu1[4]}
    local idle2=${cpu2[4]}

    local total1=0
    local total2=0
    for v in "${cpu1[@]:1}"; do total1=$((total1 + v)); done
    for v in "${cpu2[@]:1}"; do total2=$((total2 + v)); done

    local dtotal=$(( total2 - total1 ))
    local didle=$(( idle2 - idle1 ))

    # CPU usage в процентах (умноженный на 100 для целочисленной арифметики)
    if [ "$dtotal" -gt 0 ]; then
        CPU_USAGE=$(( (dtotal - didle) * 10000 / dtotal ))
        # Формат: X.XX (делим на 100)
        CPU_USAGE_PCT=$(awk "BEGIN {printf \"%.2f\", $CPU_USAGE / 100}")
    else
        CPU_USAGE_PCT="0.00"
    fi

    # Количество ядер
    CPU_CORES=$(nproc)
}

collect_memory() {
    local memtotal memfree memavail membuffers memcached

    while IFS=': ' read -r key value unit; do
        case "$key" in
            MemTotal)   memtotal="$value" ;;
            MemFree)    memfree="$value" ;;
            MemAvailable) memavail="$value" ;;
            Buffers)    membuffers="$value" ;;
            Cached)     memcached="$value" ;;
        esac
    done < /proc/meminfo

    # Значения в байтах (в /proc/meminfo — в kB)
    MEM_TOTAL=$(( memtotal * 1024 ))
    MEM_FREE=$(( memfree * 1024 ))
    MEM_AVAILABLE=$(( memavail * 1024 ))
    MEM_USED=$(( (memtotal - memavail) * 1024 ))

    # Процент использования
    if [ "$memtotal" -gt 0 ]; then
        MEM_USED_PCT=$(awk "BEGIN {printf \"%.2f\", ($memtotal - $memavail) * 100 / $memtotal}")
    else
        MEM_USED_PCT="0.00"
    fi
}

collect_disk() {
    # Берём корневой раздел /
    local line
    line=$(df -B1 / | awk 'NR==2')

    DISK_TOTAL=$(echo "$line" | awk '{print $2}')
    DISK_USED=$(echo "$line" | awk '{print $3}')
    DISK_FREE=$(echo "$line" | awk '{print $4}')

    if [ "$DISK_TOTAL" -gt 0 ]; then
        DISK_USED_PCT=$(awk "BEGIN {printf \"%.2f\", $DISK_USED * 100 / $DISK_TOTAL}")
    else
        DISK_USED_PCT="0.00"
    fi

    DISK_MOUNTPOINT="/"
    DISK_DEVICE=$(df / | awk 'NR==2 {print $1}')
}
