#!/bin/bash
# Auto-Promoter Loop - ejecuta promoción cada hora
while true; do
    cd /tmp/rankuppro
    python3 auto-promote.py >> /tmp/rankuppro/log.txt 2>&1
    echo "--- Esperando 1 hora ---" >> /tmp/rankuppro/log.txt
    echo "$(date) - Ciclo completado. Próximo en 1 hora..."
    sleep 3600
done
