#!/bin/sh
# Build Hurrican as a WebAssembly/HTML5 game using the Emscripten SDK.
#
# Usage:
#   EMSDK=/path/to/emsdk ./web/build.sh
# or have emcc available in PATH.
#
# Output is written to docs/ (index.html, hurrican.js, hurrican.wasm,
# hurrican.data), which is what GitHub Pages serves from the "/docs" path.
# Serve that directory over HTTP (e.g. GitHub Pages) and open index.html.
set -e

cd "$(dirname "$0")/.."
ROOT="$(pwd)"
OUT="$ROOT/docs"
mkdir -p "$OUT"

if ! command -v em++ >/dev/null 2>&1; then
    if [ -n "$EMSDK" ] && [ -f "$EMSDK/emsdk_env.sh" ]; then
        # shellcheck disable=SC1091
        . "$EMSDK/emsdk_env.sh" >/dev/null 2>&1 || true
    fi
fi

SOURCES=$(find Hurrican/src -name '*.cpp' | sort)

# shellcheck disable=SC2086
em++ -std=c++17 -O2 \
    -DUSE_GL2 -DUSE_GLES2 -DUSE_FBO -DUSE_FAST_RNG -DENABLE_CONSOLE_COMMANDS \
    -IHurrican/src -IHurrican/src/SDLPort -IHurrican/3rdparty/glm \
    $SOURCES \
    -sUSE_SDL=2 -sUSE_SDL_IMAGE=2 -sUSE_SDL_MIXER=2 \
    -sSDL2_IMAGE_FORMATS=png,jpg \
    -sSDL2_MIXER_FORMATS=mod,wav,ogg \
    -sUSE_WEBGL2=1 -sMIN_WEBGL_VERSION=2 -sMAX_WEBGL_VERSION=2 \
    -sLEGACY_GL_EMULATION=1 \
    -sALLOW_MEMORY_GROWTH=1 -sINITIAL_MEMORY=268435456 -sSTACK_SIZE=5MB \
    -sENVIRONMENT=web -sASSERTIONS=0 \
    -sEXPORTED_RUNTIME_METHODS=FS,ccall,cwrap \
    --preload-file Hurrican/data@/data \
    --preload-file Hurrican/lang@/lang \
    --shell-file web/shell.html \
    -o "$OUT/index.html"

# Rename generated JS to a stable name for nicer URLs/caching.
if [ -f "$OUT/index.js" ]; then
    mv "$OUT/index.js" "$OUT/hurrican.js"
    sed -i 's/index\.js/hurrican.js/g' "$OUT/index.html"
fi
if [ -f "$OUT/index.wasm" ]; then
    mv "$OUT/index.wasm" "$OUT/hurrican.wasm"
    sed -i 's/index\.wasm/hurrican.wasm/g' "$OUT/hurrican.js" 2>/dev/null || true
fi
if [ -f "$OUT/index.data" ]; then
    mv "$OUT/index.data" "$OUT/hurrican.data"
    sed -i 's/index\.data/hurrican.data/g' "$OUT/hurrican.js" 2>/dev/null || true
fi

echo "Build finished: $OUT"
ls -la "$OUT"
