# jonaienq/homebrew-tap

Homebrew tap for **[`agentic`](https://github.com/jonaienq/agentic)** — a unified **15-tool**, zero-runtime-dependency **C23** CLI toolkit.

Prebuilt tarballs ship for **macOS arm64** (zero non-system dylibs) and **Linux `x86_64` / `aarch64`** (static `musl` binaries).

## Install with Homebrew

```sh
brew install jonaienq/tap/agentic
```

This installs all 15 binaries (`cfd`, `crg`, `cjq`, `cawk`, `cdu`, `cyq`, `cflock`, `csd`, `cjsonl`, `ctypos`, `cwt`, `csed`, `csort`, `cuniq`, `cwc`), man pages, and shell completions.

## Quick Install (`curl | sh`, macOS & Linux)

```sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/agentic/main/install.sh | sh

# Or install a subset:
TOOLS="cfd crg cjq cawk cdu" curl -fsSL https://raw.githubusercontent.com/jonaienq/agentic/main/install.sh | sh
```

## Included Tools

| Tool | Drop-in / Purpose | Stripped Size (macOS arm64) |
|---|---|---:|
| **`cfd`** | Parallel file finder (`fd` / `bfd` / `find`) | 167 KiB |
| **`crg`** | Parallel regex search (`rg` / `bgrep` / `grep`) | 263 KiB |
| **`cjq`** | Fast JSON processor (`jq` / `bjq`) | 393 KiB |
| **`cawk`** | Fast AWK bytecode VM (`awk` / `bawk`) | 262 KiB |
| **`cdu`** | Parallel disk usage analyzer (`du` / `bdu` / `ncdu`) | 197 KiB |
| **`cyq`** | YAML 1.2 + TOML 1.0 + JSON query, edit & convert | 180 KiB |
| **`cflock`** | Portable macOS + Linux `flock(2)` with JSON metadata | 34 KiB |
| **`csd`** | Parallel SIMD + lazy PCRE2 search-and-replace with diff preview | 84 KiB |
| **`cjsonl`** | Zero-DOM streaming JSONL slicer & exact `p50`–`p999` stats | 84 KiB |
| **`ctypos`** | `_typos.toml`-compatible parallel typo checker | 132 KiB |
| **`cwt`** | Zero-subprocess parallel git worktree & disk scanner | 67 KiB |
| **`csed`** | Fast streaming `sed` with SIMD fast paths | 99 KiB |
| **`csort`** | Parallel radix + introsort `sort` with external merge spill | 83 KiB |
| **`cuniq`** | SIMD streaming `uniq` + `--unsorted` & `--top N` | 51 KiB |
| **`cwc`** | Memory-bandwidth SIMD + parallel `wc` | 50 KiB |

## License

MIT
