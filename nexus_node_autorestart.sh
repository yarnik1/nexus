#!/bin/bash
source /root/.bashrc

read -p "Введіть NODE ID: " NODE_ID

while true; do
    echo "=== Запускаю ноду Nexus з NODE ID: $NODE_ID ==="
    /root/glibc-2.39/lib/ld-linux-x86-64.so.2 \
      --library-path /root/glibc-2.39/lib:/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu \
      /root/.nexus/bin/nexus-network start --node-id "$NODE_ID"

    echo "Нода завершила роботу з кодом $?. Перезапуск через 5 секунд..."
    sleep 5
done
