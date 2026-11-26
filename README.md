# 🎬 Subtitula

**Subtítulos automáticos con IA para tu Mac — sin que tu Mac sufra.**

Subtitula es una app de subtítulos con Whisper pensada para ordenadores con poca RAM. ¿El problema? Apps como **Buzz** o **AutoSubs** intentan ejecutar el modelo de Whisper *en tu Mac*, y con 8 GB de RAM se quedan **clavadas en 0 %** para siempre. Subtitula lo resuelve de raíz: **la transcripción se ejecuta en el servidor**, tu Mac solo sube el archivo, ve el progreso y descarga el resultado.

---

## 📸 Capturas

| Principal | Editor de subtítulos |
| --- | --- |
| ![Subtitula — pantalla principal](https://preview-chat-88eae8a8-cd1b-4de4-9937-f9cc534f76bf.space-z.ai/screenshots/home-cat.png) | ![Subtitula — editor de subtítulos](https://preview-chat-88eae8a8-cd1b-4de4-9937-f9cc534f76bf.space-z.ai/screenshots/editor-ca.png) |

*Interfaz disponible en **català, español y english**.*

---

## 🚀 Dos formas de usarla

### 1. En el navegador (nada que instalar)
👉 **[Abrir Subtitula online](https://preview-chat-88eae8a8-cd1b-4de4-9937-f9cc534f76bf.space-z.ai/)**

### 2. Como app de macOS (se abre en su propia ventana, estilo Chrome App)
Descarga el ZIP, descomprímelo y arrastra `Subtitula.app` a tu carpeta **Aplicaciones**:

👉 **[Descargar Subtitula-mac.zip](https://preview-chat-88eae8a8-cd1b-4de4-9937-f9cc534f76bf.space-z.ai/Subtitula-mac.zip)**

> 💡 ¿Prefieres la terminal? Descarga [`make-subtitula-app.sh`](make-subtitula-app.sh) de este repo y ejecuta `bash make-subtitula-app.sh` en tu Mac: descarga la app y la deja instalada en Aplicaciones en un solo paso.

### Instalación de la app (macOS)

1. Descarga y descomprime `Subtitula-mac.zip`.
2. Arrastra `Subtitula.app` a **Aplicaciones**.
3. La app **no está firmada** (es un proyecto personal), así que la primera vez:
   **clic derecho sobre la app → Abrir → Abrir**. Solo hay que hacerlo una vez.
4. Se abrirá una ventana limpia propia (sin pestañas ni barra de direcciones): es la web funcionando dentro de Chrome/Brave/Edge en modo app. Necesitas internet, porque **la transcripción ocurre en el servidor**.

---

## ✨ Qué hace

- 🎧 Acepta **audio y vídeo**: `mp3, wav, m4a, mp4, mov, mkv, webm` (hasta **2 GB**)
- 🌍 Transcripción en **catalán, español, inglés** (o detección automática)
- 🧠 Tres niveles de Whisper:
  - **Ràpid** (Base) — borradores veloces
  - **Qualitat** (Small) — mejor puntuación y acentos *(por defecto)*
  - **Màxim** (Medium) — máxima precisión, más lento
- 📝 SRT profesional: control de **caracteres por línea** (42 por defecto) y **1 o 2 líneas**, con reajuste inteligente de cortes
- 👀 **Editor integrado**: escucha el audio, ve cada subtítulo sincronizado y corrige el texto al vuelo
- ⬇️ Exporta **SRT**, **VTT** o copia el texto plano
- 🔗 Cada trabajo tiene su enlace: recupera tus subtítulos aunque cierres la pestaña

## 🛠️ Cómo funciona

1. Arrastras tu archivo → se sube al servidor (en streaming, sin cargar tu RAM).
2. Un proceso **faster-whisper** (CPU, int8) transcribe en el servidor con ffmpeg para el decodificado.
3. El motor de líneas parte las frases respetando tu límite de caracteres y líneas (SRT de calidad para vídeos y redes).
4. Editas, descargas o copias el resultado. Tu archivo se puede borrar desde la misma interfaz.

> ⚠️ **Nota**: la instancia online actual es de demostración y puede cambiar de dirección. Si el enlace deja de funcionar, avísame y te paso el nuevo (la app se puede regenerar en un momento con el enlace actualizado).

---

## 🗣️ Idiomas de la interfaz

La app se usa igual en:

- **Català** (por defecto) · **Español** · **English** — cambiable con un clic arriba a la derecha.

---

*Hecho con ❤️ para que ninguna Mac de 8 GB vuelva a quedarse en 0 %.*
