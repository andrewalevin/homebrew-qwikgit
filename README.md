# 🍷 QwikGit — Homebrew Tap

Homebrew formula for [QwikGit Core](https://github.com/andrewalevin/qwikgit-core), a lightweight Git automation CLI written in Bash.

This tap installs QwikGit and provides convenient command aliases for everyday Git operations.

## 📦 Installation

Add the tap:

```bash
brew tap andrewalevin/qwikgit-homebrew \
  https://github.com/andrewalevin/qwikgit-homebrew
```

Install QwikGit:

```bash
brew install qwikgit
```

## 🚀 Usage

QwikGit provides four executable commands:

| Command | Description |
|---|---|
| `qwikgit` | Git Add, Commit & Push |
| `qw` | Alias for `qwikgit` |
| `12` | Alias for `qwikgit commit` |
| `23` | Alias for `qwikgit tag` |

### Git Add, Commit & Push

```bash
qwikgit
qwikgit "Update README"

qw
qw "Fix bug"

12
12 "Add new feature"
```

If no commit message is provided, QwikGit automatically generates one using the current date and time.

### Git Tag & Release

```bash
qwikgit tag
qwikgit tag v0.1.2

23
23 v0.1.2
```

When no tag is specified, QwikGit automatically detects the project version from `pyproject.toml` and creates the corresponding Git tag.

## 🔄 Update

Update Homebrew and upgrade QwikGit:

```bash
brew update
brew upgrade qwikgit
```

## 🛠 Maintaining This Tap

The Homebrew tap distributes releases published in [QwikGit Core](https://github.com/andrewalevin/qwikgit-core).

To publish a new version:

1. Create and publish a versioned release in [QwikGit Core Releases](https://github.com/andrewalevin/qwikgit-core/releases).
2. Calculate the SHA256 checksum of the release archive:

   ```bash
   curl -L --fail --silent --show-error \
     https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.1.tar.gz \
     | shasum -a 256
   ```

3. Update `Formula/qwikgit.rb`:
   - `url` — new Core release archive URL.
   - `sha256` — calculated checksum.
   - `version` — new release version.

4. Test the formula:

   ```bash
   brew audit --strict --new --formula Formula/qwikgit.rb
   brew install --build-from-source ./Formula/qwikgit.rb
   brew test qwikgit
   ```

5. Commit and push the changes to this repository.

## 🔗 Links

- [QwikGit Core — Source Code](https://github.com/andrewalevin/qwikgit-core)
- [QwikGit Core — Releases](https://github.com/andrewalevin/qwikgit-core/releases)
- [Homebrew Formula](Formula/qwikgit.rb)

## License

MIT

2