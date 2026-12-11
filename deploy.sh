#!/usr/bin/env bash
# PDE (Pez Dorado Elefante) — despliegue y validación local
# Uso:
#   ./deploy.sh check     # valida integridad, marca y tests
#   ./deploy.sh package   # regenera dist/ (zips reproducibles)
#   ./deploy.sh install-opencode DEST   # instala el runtime en DEST
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-help}" in
  check)
    echo '== Marcas residuales (debe ser 0) =='
    n=$(grep -ri 'elephant\|goldfish\|\begm\b\|egm\.dev\|github\.com/google' --exclude-dir=.git --exclude-dir=dist --exclude-dir=node_modules . 2>/dev/null | grep -iv 'elefante\|pez dorado\|pde\|medium.com\|biology.ox.ac.uk' | wc -l)
    echo "residuos: $n (0 = marca original purgada)"
    [ "$n" = "0" ] && echo 'OK: sin marca original' || { echo 'FALLO: queda marca original'; exit 1; }
    echo '== Suite de tests unitarios =='
    python3 -m pytest tests/unit -q
    ;;
  package)
    python3 scripts/pack_plugin.py --target claude --output dist
    python3 scripts/pack_plugin.py --target openai --output dist
    echo 'dist/ regenerada:'; ls -la dist/*.zip
    ;;
  install-opencode)
    dest="${2:?uso: $0 install-opencode <destino>}"
    python3 adapters/opencode/install.py "$dest"
    ;;
  *)
    sed -n '2,9p' "$0"; exit 1 ;;
esac