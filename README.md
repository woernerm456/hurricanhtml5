# Hurrican HTML5

HTML5/WebAssembly port of the freeware jump'n'run **Hurrican** (a Turrican
clone by Poke53280 / Jörg M. Winterstein), based on the open source code at
<https://github.com/HurricanGame/Hurrican>.

The game is compiled to WebAssembly with Emscripten (SDL2 + WebGL2) and runs
entirely in the browser — no installation required.

## Play

Open `web/build/index.html` over HTTP, e.g. via GitHub Pages
(<https://woernerm456.github.io/hurricanhtml5/>, serving `web/build/`).

Any static file server works, for example:

```sh
cd web/build
python3 -m http.server 8000
# then open http://localhost:8000/
```

## Controls

- Arrow keys / WASD: move and jump
- Ctrl / left mouse button: fire
- Shift: weapon special
- Enter in menus; Esc: pause menu

## Repository layout

- `Hurrican/` — game source code (exported from
  <https://github.com/HurricanGame/Hurrican>), with small Emscripten
  compatibility patches in `Hurrican/src/SDLPort/opengl.hpp` and
  `Hurrican/src/Main.cpp` (guarded by `#ifdef __EMSCRIPTEN__`)
- `web/build.sh` — build script (requires the Emscripten SDK: `emcc` in PATH
  or the `EMSDK` env var)
- `web/shell.html` — HTML shell template used for the build
- `web/build/` — prebuilt playable output (`index.html`, `hurrican.js`,
  `hurrican.wasm`, `hurrican.data` with all game assets)

## Rebuilding

```sh
EMSDK=/path/to/emsdk ./web/build.sh
```

## License

Hurrican is freeware; the original game and its assets are (c) 2002 Jörg M.
Winterstein (Poke53280). See `Hurrican/README.txt` and
<https://github.com/HurricanGame/Hurrican> for the upstream license terms.
