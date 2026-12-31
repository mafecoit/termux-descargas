# Descargador de video y MP3 para Android (Termux)

Automatización en Bash para Android. Al compartir un enlace de video con Termux, pregunta qué descargar: el video completo o solo el audio en MP3. También saca el audio de los videos guardados en el celular.

## Qué hace

| Script | Función |
|---|---|
| `termux-url-opener` | Recibe el enlace compartido y muestra el menú |
| `descargar-video` | Descarga el video en MP4, hasta 1080p |
| `sacar-audio` | Lista los 15 videos más recientes del celular y convierte a MP3 el que se elija |

El MP3 incluye título, artista y carátula: la miniatura del video, recortada en cuadrado. Todo se guarda en la carpeta Descargas.

## Instalación

Requiere [Termux](https://termux.dev) en Android.

```bash
pkg install -y git
git clone https://github.com/mafecoit/termux-descargas
bash termux-descargas/instalar.sh
```

Si Android pide permiso de almacenamiento, hay que aceptarlo.

## Uso

**Desde un enlace:** en la app del video, tocar **Compartir → Termux** y elegir.

```
¿Qué quieres descargar?
  1) Video completo
  2) Solo audio (música MP3)
Elige 1 o 2:
```

**Desde un video guardado:** abrir Termux y escribir `sacar-audio`.

## Cómo funciona

- Termux ejecuta `~/bin/termux-url-opener` cuando otra app le comparte un enlace, y le pasa la dirección como argumento.
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) descarga el contenido, y usa Node.js para procesar las páginas que lo necesitan.
- [FFmpeg](https://ffmpeg.org) une imagen y sonido, convierte a MP3 y recorta la carátula.

## Si deja de funcionar

Los sitios cambian seguido. Lo primero es actualizar:

```bash
pip install -U "yt-dlp[default]"
```

Si FFmpeg muestra `CANNOT LINK EXECUTABLE`, hay paquetes desactualizados: se arregla con `pkg upgrade`.

## Uso responsable

Herramienta de uso personal, para contenido propio, de licencia libre o con permiso del autor. Cada quien debe respetar los derechos de autor y los términos de cada plataforma.

## Autor

Mauricio Córdova Iturbe. Desarrollado con apoyo de Claude y probado en Android con Termux.
