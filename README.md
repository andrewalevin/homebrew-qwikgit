
# QwikGit

Lightweight Git automation CLI written in Bash.

QwikGit provides simple commands for automating Git commits, pushes and releases.

## Installation

Install using Homebrew:

```bash
brew tap andrewalevin/qwikgit
brew install qwikgit
```

## Usage

### Commit & Push

Automatically commit and push changes with a timestamp:

```bash
qwikgit 12
```

Use a custom commit message:

```bash
qwikgit 12 Update README
```

### Release

Automatically detect the project version, commit changes, create a Git tag and push everything to the remote repository:

```bash
qwikgit 23
```

The release tag follows the `vVERSION` format.

## Requirements

- Git
- Bash
- Python 3.11+ (for pyproject.toml version detection)

## Updating

```bash
brew upgrade qwikgit
```

## License

MIT
