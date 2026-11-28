# M2L Product Studio · Homebrew tap

Homebrew casks for apps by [M2L Product Studio](https://m2l.studio).

```bash
brew tap m2l-product-studio/tap
```

Homebrew asks for a one-time `brew trust` before installing anything from a tap outside its official repository.

## Casks

| App | Description |
| --- | --- |
| [Glance](https://github.com/M2L-Product-Studio/glance) | Minimal menu bar monitor for CPU and RAM |

```bash
brew trust --cask m2l-product-studio/tap/glance
brew install --cask m2l-product-studio/tap/glance
```

Update with `brew upgrade --cask glance`. Remove with `brew uninstall --cask glance`.
