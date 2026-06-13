#!/bin/bash
# Script de inicio automático - ejecutar al abrir la app
cd /tmp/rankuppro

# Iniciar cron si no está corriendo
pgrep -f crond > /dev/null || /usr/sbin/crond

# Iniciar tmux si no está corriendo
tmux has-session -t promoter 2>/dev/null || tmux new-session -d -s promoter "python3 auto-promote-v2.py loop"

echo "✅ Sistema iniciado: $(date)"
