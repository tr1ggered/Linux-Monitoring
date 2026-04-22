#!/bin/bash

# Формирует страницу метрик в формате Prometheus
# На вход получает путь к файлу, куда писать метрики

OUTPUT_FILE="$1"

if [ -z "$OUTPUT_FILE" ]; then
    echo "Usage: $0 <output_file>"
    exit 1
fi

# Время генерации (unix time)
TIMESTAMP=$(date +%s)

cat > "$OUTPUT_FILE" <<EOF
# HELP node_custom_cpu_usage_percent CPU usage in percent
# TYPE node_custom_cpu_usage_percent gauge
node_custom_cpu_usage_percent ${CPU_USAGE_PCT}

# HELP node_custom_cpu_cores Number of CPU cores
# TYPE node_custom_cpu_cores gauge
node_custom_cpu_cores ${CPU_CORES}

# HELP node_custom_memory_total_bytes Total memory in bytes
# TYPE node_custom_memory_total_bytes gauge
node_custom_memory_total_bytes ${MEM_TOTAL}

# HELP node_custom_memory_used_bytes Used memory in bytes
# TYPE node_custom_memory_used_bytes gauge
node_custom_memory_used_bytes ${MEM_USED}

# HELP node_custom_memory_free_bytes Free memory in bytes
# TYPE node_custom_memory_free_bytes gauge
node_custom_memory_free_bytes ${MEM_FREE}

# HELP node_custom_memory_used_percent Memory usage in percent
# TYPE node_custom_memory_used_percent gauge
node_custom_memory_used_percent ${MEM_USED_PCT}

# HELP node_custom_disk_total_bytes Total disk size in bytes
# TYPE node_custom_disk_total_bytes gauge
node_custom_disk_total_bytes{mountpoint="${DISK_MOUNTPOINT}",device="${DISK_DEVICE}"} ${DISK_TOTAL}

# HELP node_custom_disk_used_bytes Used disk space in bytes
# TYPE node_custom_disk_used_bytes gauge
node_custom_disk_used_bytes{mountpoint="${DISK_MOUNTPOINT}",device="${DISK_DEVICE}"} ${DISK_USED}

# HELP node_custom_disk_free_bytes Free disk space in bytes
# TYPE node_custom_disk_free_bytes gauge
node_custom_disk_free_bytes{mountpoint="${DISK_MOUNTPOINT}",device="${DISK_DEVICE}"} ${DISK_FREE}

# HELP node_custom_disk_used_percent Disk usage in percent
# TYPE node_custom_disk_used_percent gauge
node_custom_disk_used_percent{mountpoint="${DISK_MOUNTPOINT}",device="${DISK_DEVICE}"} ${DISK_USED_PCT}

# HELP node_custom_metrics_timestamp_seconds Timestamp of metrics generation
# TYPE node_custom_metrics_timestamp_seconds gauge
node_custom_metrics_timestamp_seconds ${TIMESTAMP}
EOF
