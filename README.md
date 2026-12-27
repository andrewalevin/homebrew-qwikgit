# 🍷 QwikGit — Homebrew Tap 🍺

Homebrew formula for [QwikGit](https://github.com/andrewalevin/qwikgit), a lightweight Git automation CLI written in Bash.

## 📦 Installation

```bash
brew tap andrewalevin/qwikgit
brew install qwikgit
```

Or install directly:

```bash
brew install andrewalevin/qwikgit/qwikgit
```

## 🚀 Usage

### Git Add, Commit & Push

```bash
qwikgit 12
qwikgit 12 Update README
```

### Git Release

```bash
qwikgit 23
```

See the [QwikGit repository](https://github.com/andrewalevin/qwikgit) for command documentation and implementation details.

## 🔄 Update

```bash
brew update
brew upgrade qwikgit
```

## 🛠 Maintaining This Tap

To publish a new version:

1. Create a versioned release in the [QwikGit repository](https://github.com/andrewalevin/qwikgit/releases).
2. Update the version tag in `Formula/qwikgit.rb`.
3. Calculate the SHA256 checksum of the release archive:

   ```bash
   curl -L https://github.com/andrewalevin/qwikgit/archive/refs/tags/v0.1.1.tar.gz | shasum -a 256
   ```

4. Update the `url` and `sha256` fields in the formula.
5. Test the formula:

   ```bash
   brew audit --strict --new --formula Formula/qwikgit.rb
   brew install --build-from-source ./Formula/qwikgit.rb
   brew test qwikgit
   ```

6. Commit and push the changes to this repository.

## 🔗 Links

- [QwikGit — Source Code](https://github.com/andrewalevin/qwikgit)
- [QwikGit — Releases](https://github.com/andrewalevin/qwikgit/releases)
- [Homebrew Formula](Formula/qwikgit.rb)

## License

MIT


