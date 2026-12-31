#!/data/data/com.termux/files/usr/bin/bash
# Instala las dependencias y copia los scripts a su lugar en Termux.
set -e
cd "$(dirname "$0")"

pkg upgrade -y
pkg install -y python ffmpeg
command -v node >/dev/null || pkg install -y nodejs
pip install -U "yt-dlp[default]"
[ -d "$HOME/storage/downloads" ] || termux-setup-storage

mkdir -p "$HOME/bin"
# Si ya había otro termux-url-opener, guarda una copia antes de reemplazarlo.
if [ -e "$HOME/bin/termux-url-opener" ] && \
   ! cmp -s bin/termux-url-opener "$HOME/bin/termux-url-opener"; then
  cp "$HOME/bin/termux-url-opener" "$HOME/bin/termux-url-opener.anterior"
fi
install -m 700 bin/termux-url-opener bin/descargar-video "$HOME/bin/"
install -m 700 bin/sacar-audio "$PREFIX/bin/"
echo "Listo. Comparte un enlace a Termux o escribe: sacar-audio"
