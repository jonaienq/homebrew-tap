# jonaienq Homebrew Tap

Official [Homebrew](https://brew.sh/) tap for the **C23** zero-dependency CLI suite (`cfd`, `crg`, `cjq`, `cawk`, `cdu`).

Prebuilt bottles/tarballs ship for **macOS arm64** (zero non-system dylibs) and **Linux x86_64 / arm64** (static `musl`), including shell completions (`bash`, `zsh`, `fish`) and man pages.

## Install via Homebrew

```sh
brew tap jonaienq/tap
brew install cfd crg cjq cawk cdu
```

Or install any tool directly:

```sh
brew install jonaienq/tap/cfd
brew install jonaienq/tap/crg
brew install jonaienq/tap/cjq
brew install jonaienq/tap/cawk
brew install jonaienq/tap/cdu
```

## Quick Install (`curl | sh`, macOS & Linux)

```sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/cfd/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/crg/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/cjq/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/cawk/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/jonaienq/cdu/main/install.sh | sh
```

## Tools

| Tool | Drop-in for | Stripped Size (macOS arm64) | Repository |
|---|---|---:|---|
| **`cfd`** | `fd` / `bfd` | ~184 KiB | [jonaienq/cfd](https://github.com/jonaienq/cfd) |
| **`crg`** | `rg` / `bgrep` | ~344 KiB | [jonaienq/crg](https://github.com/jonaienq/crg) |
| **`cjq`** | `jq` / `bjq` | ~377 KiB | [jonaienq/cjq](https://github.com/jonaienq/cjq) |
| **`cawk`** | `awk` / `bawk` | ~262 KiB | [jonaienq/cawk](https://github.com/jonaienq/cawk) |
| **`cdu`** | `du` / `bdu` | ~198 KiB | [jonaienq/cdu](https://github.com/jonaienq/cdu) |

## License

MIT
