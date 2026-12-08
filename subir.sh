#!/usr/bin/env bash
# Sube el proyecto a GitHub tarea por tarea (una rama y un commit por tarea).
# Uso:  ./subir.sh inicio      (una sola vez)
#       ./subir.sh T01         (luego T02, T03... en orden, cuando el PR anterior ya este integrado)
set -euo pipefail

GH_USER="260110794-ai"
REMOTE="${REMOTE:-https://github.com/${GH_USER}/proyecto-1b.git}"
AQUI="$(cd "$(dirname "$0")" && pwd)"
FINAL="$AQUI/final"
ETAPAS="$AQUI/etapas"
REPO="$AQUI/repo"

declare -A RAMA=(
 [T01]=organizacion/asignaciones [T02]=estructura/base [T03]=web/planteamiento
 [T04]=web/metodologia [T05]=web/integrantes [T06]=java/problema-1
 [T07]=docs/problema-1 [T08]=pruebas/problema-1 [T09]=java/problema-2
 [T10]=docs/problema-2 [T11]=pruebas/problema-2 [T12]=web/resultados
 [T13]=web/estilos [T14]=docs/presentacion [T15]=docs/portada-repo [T16]=revision/final)
declare -A MSG=(
 [T01]="registro de tareas y guia de la actividad"
 [T02]="estructura base del repositorio"
 [T03]="titulo, objetivo y problematica"
 [T04]="metodologia en la pagina web"
 [T05]="tabla de integrantes y fotografia"
 [T06]="solucion Java del problema 1 (financiero-logico)"
 [T07]="README del problema 1"
 [T08]="casos de prueba del problema 1"
 [T09]="solucion Java del problema 2 (geometrico-vectorial)"
 [T10]="README del problema 2"
 [T11]="casos de prueba del problema 2"
 [T12]="analisis de resultados y conclusion"
 [T13]="estilos de la pagina web"
 [T14]="presentacion final"
 [T15]="README de portada del repositorio"
 [T16]="revision final de la entrega")
declare -A DEP=(
 [T01]="" [T02]="T01" [T03]="T02" [T04]="T03" [T05]="T04" [T06]="T02"
 [T07]="T06" [T08]="T06" [T09]="T02" [T10]="T09" [T11]="T09"
 [T12]="T05 T07 T08 T10 T11" [T13]="T12" [T14]="T12" [T15]="T13 T14" [T16]="T15")

put() { # put <origen relativo a final/> [destino]
  local src="$FINAL/$1" dst="${2:-$1}"
  [ -e "$src" ] || { echo "Falta el archivo: $src"; exit 1; }
  mkdir -p "$(dirname "$REPO/$dst")"; cp "$src" "$REPO/$dst"
}
putraw() { mkdir -p "$(dirname "$REPO/$2")"; cp "$1" "$REPO/$2"; }
keep() { mkdir -p "$REPO/$1"; touch "$REPO/$1/.gitkeep"; }
unkeep() { git -C "$REPO" rm -q --ignore-unmatch "$1/.gitkeep" 2>/dev/null || true; rm -f "$REPO/$1/.gitkeep"; }

if [ $# -ne 1 ]; then echo "Uso: ./subir.sh inicio | T01 .. T16"; exit 1; fi
CMD="$1"

if [ -z "$(git config --global user.name || true)" ] || [ -z "$(git config --global user.email || true)" ]; then
  echo "Configura tu nombre y correo de Git primero:"
  echo '  git config --global user.name "Luis Garcia Serrano"'
  echo '  git config --global user.email "tu-correo-de-github@ejemplo.com"'
  exit 1
fi

if [ "$CMD" = "inicio" ]; then
  [ -e "$REPO" ] && { echo "Ya existe $REPO. Borra esa carpeta si quieres empezar de nuevo."; exit 1; }
  mkdir -p "$REPO"; cd "$REPO"
  git init -q -b main
  printf '# proyecto-1b\n' > README.md
  git add README.md
  git commit -q -m "Commit inicial"
  git remote add origin "$REMOTE"
  git push -u origin main
  echo; echo "Listo. Ahora ejecuta:  ./subir.sh T01"
  exit 0
fi

[ -n "${RAMA[$CMD]:-}" ] || { echo "Tarea desconocida: $CMD"; exit 1; }
[ -d "$REPO/.git" ] || { echo "Primero ejecuta: ./subir.sh inicio"; exit 1; }
cd "$REPO"
git checkout -q main
git pull -q --ff-only origin main

# Verifica que las tareas previas ya esten integradas en main
LOG="$(git log main --format='%s%n%b')"
if [ -z "${FORZAR:-}" ]; then
  for d in ${DEP[$CMD]}; do
    if ! grep -Eq "\b$d\b" <<<"$LOG"; then
      echo "Falta integrar $d en main antes de $CMD."
      echo "Abre y acepta su Pull Request en GitHub, y vuelve a ejecutar este comando."
      exit 1
    fi
  done
fi
if grep -Eq "\b$CMD\b" <<<"$LOG"; then
  echo "$CMD ya esta integrada en main."; exit 1
fi

git checkout -q -b "${RAMA[$CMD]}"

case "$CMD" in
 T01) put TAREAS.md; put docs/guia-actividad.docx ;;
 T02)
   put .gitignore
   putraw "$ETAPAS/index_T02.html" index.html
   mkdir -p "$REPO/css"; echo "/* Estilos de la pagina: se completan en T13 */" > "$REPO/css/estilos.css"
   keep img/integrantes; keep img/resultados; keep presentacion
   for n in 1 2; do
     mkdir -p "$REPO/problemas/problema-$n"
     printf '# Problema %s\n\nPendiente.\n' "$n" > "$REPO/problemas/problema-$n/README.md"
     keep problemas/problema-$n/src; keep problemas/problema-$n/pruebas
   done ;;
 T03) putraw "$ETAPAS/index_T03.html" index.html ;;
 T04) putraw "$ETAPAS/index_T04.html" index.html ;;
 T05) putraw "$ETAPAS/index_T05.html" index.html; unkeep img/integrantes
      put img/integrantes/luis-garcia.jpg ;;
 T06) unkeep problemas/problema-1/src; put problemas/problema-1/src/Problema1.java ;;
 T07) put problemas/problema-1/README.md ;;
 T08) unkeep problemas/problema-1/pruebas; put problemas/problema-1/pruebas/casos-prueba.md ;;
 T09) unkeep problemas/problema-2/src; put problemas/problema-2/src/Problema2.java ;;
 T10) put problemas/problema-2/README.md ;;
 T11) unkeep problemas/problema-2/pruebas; put problemas/problema-2/pruebas/casos-prueba.md ;;
 T12) putraw "$ETAPAS/index_T12.html" index.html ;;
 T13) put css/estilos.css ;;
 T14) unkeep presentacion; put presentacion/guion-presentacion.md
      if [ -e "$FINAL/presentacion/presentacion.pdf" ]; then put presentacion/presentacion.pdf
      else echo "AVISO: no encontre final/presentacion/presentacion.pdf; subo solo el guion."; fi
      for f in "$FINAL"/presentacion/*.pptx "$FINAL"/presentacion/*.odp; do
        [ -e "$f" ] && put "presentacion/$(basename "$f")"; done ;;
 T15) put README.md ;;
 T16) put docs/revision-final.md ;;
esac

git add -A
if git diff --cached --quiet; then echo "No hay cambios que subir para $CMD."; exit 1; fi
git commit -q -m "$CMD: ${MSG[$CMD]}"
git push -q -u origin "${RAMA[$CMD]}"

echo
echo "Rama subida: ${RAMA[$CMD]}"
echo "1) Abre el Pull Request (base: main), con este titulo:  $CMD: ${MSG[$CMD]}"
echo "   https://github.com/${GH_USER}/proyecto-1b/compare/main...${RAMA[$CMD]}?expand=1"
echo "2) Pide la revision, integra el PR en GitHub y copia su enlace en TAREAS.md."
echo "3) Luego ejecuta la siguiente tarea."
