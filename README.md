# JhumanJ Homebrew Tap

Homebrew formulae for open-source tools maintained by
[JhumanJ](https://github.com/JhumanJ).

## Tailpreview

Private HTTPS previews for already-running localhost services over Tailscale
Serve.

```bash
brew install jhumanj/tap/tailpreview
tailpreview doctor
```

Homebrew selects the correct macOS or Linux archive for the current CPU,
verifies its release checksum, installs Caddy as a dependency, and links the
`tailpreview` command into Homebrew's `bin` directory.

Upgrade with:

```bash
brew upgrade tailpreview
```

Source, documentation, and releases:
[JhumanJ/tailpreview](https://github.com/JhumanJ/tailpreview).
