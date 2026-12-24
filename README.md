# jonaienq/homebrew-tap

Homebrew tap for **[`agentic`](https://github.com/jonaienq/agentic)** — a unified **15-tool**, zero-runtime-dependency **C23** CLI toolkit (**34/34 wins** vs top market rivals, **31** unit/integration/upstream-parity test suites).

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
| **`cfd`** | Parallel file finder (`fd` / `bfd` / `find`) | 184 KiB |
| **`crg`** | Parallel regex search (`rg` / `bgrep` / `grep`) | 263 KiB |
| **`cjq`** | Fast JSON processor (`jq` / `jaq` / `bjq`) | 393 KiB |
| **`cawk`** | Fast AWK bytecode VM (`awk` / `mawk` / `bawk`) | 262 KiB |
| **`cdu`** | Parallel disk usage analyzer (`du` / `dust` / `bdu` / `ncdu`) | 197 KiB |
| **`cyq`** | YAML 1.2 + TOML 1.0 + JSON query, edit & convert (`yq`) | 196 KiB |
| **`cflock`** | Portable macOS + Linux `flock(2)` with JSON metadata | 34 KiB |
| **`csd`** | Parallel SIMD + lazy PCRE2 search-and-replace (`sd`) | 101 KiB |
| **`cjsonl`** | Zero-DOM streaming JSONL slicer & exact `p50`–`p999` stats | 84 KiB |
| **`ctypos`** | `_typos.toml`-compatible parallel typo checker (`typos`) | 133 KiB |
| **`cwt`** | Zero-subprocess parallel git worktree & disk scanner | 84 KiB |
| **`csed`** | Fast streaming `sed` with SIMD + parallel chunks | 116 KiB |
| **`csort`** | Parallel MSD radix + introsort `sort` with external spill | 100 KiB |
| **`cuniq`** | Parallel SIMD `uniq` + `-U`/`--unsorted` & `--top N` | 67 KiB |
| **`cwc`** | Parallel L2-pread SIMD `wc` | 51 KiB |

## License

MIT
