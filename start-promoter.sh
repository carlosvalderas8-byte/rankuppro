#!/bin/bash
# Inicia el Auto-Promotor en segundo plano
# Ejecutar: bash start-promoter.sh

cd "$(dirname "$0")"

# Matar instancia anterior si existe
tmux kill-session -t promoter 2>/dev/null

# Iniciar nueva sesión tmux
tmux new-session -d -s promoter "python3 auto-promote-v2.py loop"

echo "✅ Auto-Promotor iniciado en tmux"
echo "📌 Para ver logs: tmux attach -t promoter"
echo "📌 Para ver estado: curl http://localhost:8080/status"
echo ""
echo "Apps activas:"
echo "  InvoicePro: https://invoicepro-2.anyclaw.store/"
echo "  RankUp Pro: https://rankuppro.anyclaw.store/"
echo "  RankUp Business: https://anyclaw.store/claim/f4a5mg"
echo "  Facebook: https://www.facebook.com/profile.php?id=61572106911286"
