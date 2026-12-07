#!/bin/sh
# Pokédex — GarlicOS (RG35XX OG)
# Localiza o executável tanto no mesmo diretório quanto em ./Pokedex/.
D="$(dirname "$0")"
case "$D" in
    /*) ;;
    *) D="$(pwd)/$D" ;;
esac
if [ -f "$D/pokedex" ]; then
    APP_DIR="$D"
elif [ -f "$D/Pokedex/pokedex" ]; then
    APP_DIR="$D/Pokedex"
else
    APP_DIR="$D"
fi
LOG="$APP_DIR/pokedex.log"

{
    echo "=== Pokédex $(date) ==="
    echo "D=$APP_DIR"
    echo "launcher=$D"
    echo "input: $(ls /dev/input/ 2>/dev/null)"
    js=""
    for f in /dev/input/js0 /dev/input/js1; do
        [ -e "$f" ] && js="$f" && break
    done
    echo "js: $js"
    echo "--- iniciando ---"
    if [ ! -f "$APP_DIR/pokedex" ]; then
        echo "ERRO: executavel nao encontrado em $APP_DIR/pokedex"
        status=127
    else
        chmod +x "$APP_DIR/pokedex" || echo "AVISO: chmod +x falhou"
        cd "$APP_DIR" || exit 1
        ./pokedex
        status=$?
    fi
    echo "exit=$status"
    echo "=== fim $(date) ==="
    exit "$status"
} > "$LOG" 2>&1
exit $?
