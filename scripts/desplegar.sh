#!/usr/bin/env bash
# desplegar.sh — prepara en dist/ lo que se publica de Reloj.
#
# Lo llama el lanzador de despliegues desde la raíz del repositorio, dentro de
# una caja aislada. No escribe nada fuera del repositorio, no usa sudo y no
# toca nginx: pasa las pruebas y copia public/ a dist/.
#
# Uso:
#   bash scripts/desplegar.sh
set -euo pipefail

if [[ ! -f package.json || ! -d public ]]; then
  echo "ERROR: ejecuta el script desde la raíz del repositorio." >&2
  exit 1
fi

echo "→ Pasando las pruebas (npm test)…"
npm test

# Reloj no se compila: lo publicado es public/ tal cual.
echo "→ Copiando public/ a dist/…"
rm -rf dist
cp -r public dist

for fichero in index.html sw.js manifest.webmanifest; do
  if [[ ! -f "dist/$fichero" ]]; then
    echo "ERROR: falta dist/$fichero." >&2
    exit 1
  fi
done

echo "✓ Listo. Lo que se publica está en dist/."
