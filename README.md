# 🍷 QwikGit — Homebrew Tap

Homebrew tap for [QwikGit Core](https://github.com/andrewalevin/qwikgit-core), a lightweight Bash-based Git automation CLI.

QwikGit automates everyday Git workflows, including commits, pushes, Git tags, and GitHub Releases.

## Installation

Add the QwikGit tap:

```bash
brew tap andrewalevin/qwikgit
```

Install QwikGit:

```bash
brew install qwikgit
```

## Usage

### Commit

Stage changes, create a commit, and push to the remote repository.

```bash
qwikgit
qwikgit commit
qwikgit c
```

Specify a commit message:

```bash
qwikgit commit "Update README"
```

If no commit message is provided, QwikGit automatically generates one using the current date and time.

### Tag

Create and push a Git tag.

```bash
qwikgit tag
qwikgit tag v1.2.3
qwikgit t
```

If no version is specified, QwikGit automatically detects the project version.

Tag creation and pushing work independently of whether new commits are required.

### Release

Create and publish a complete GitHub Release.

```bash
qwikgit release
qwikgit release v1.2.3
```

Specify a custom release title:

```bash
qwikgit release v1.2.3 --title "QwikGit 1.2.3"
```

By default, the release title matches the Git tag.

The release workflow:

1. Stages changes.
2. Creates a commit if necessary.
3. Pushes commits to the remote repository.
4. Creates a Git tag.
5. Pushes the tag.
6. Creates a GitHub Release with generated release notes.

**Requirement:** GitHub CLI (`gh`) must be installed and authenticated.

```bash
brew install gh
gh auth login
```

## Magic Commands

QwikGit can create additional short commands for frequently used workflows.

Run the Setup script to configure them.

The default commands are:

| Command | Equivalent |
|---|---|
| `12` | `qwikgit commit` |
| `23` | `qwikgit tag` |
| `34` | `qwikgit release` |

For example:

```bash
12
12 "Fix bug"

23
23 v1.2.3

34
34 v1.2.3
```

### Setup options

The setup process offers three choices:

1. **Default commands** — create `12`, `23`, and `34`.
2. **Custom commands** — choose your own command names.
3. **Skip** — do not create additional commands.

Magic Commands are standalone executable Bash scripts installed in Homebrew's `bin` directory.

They invoke the installed QwikGit executable directly and forward all arguments.

QwikGit checks for existing commands before creating new ones to avoid conflicts.

## Updating

Update Homebrew metadata and upgrade QwikGit:

```bash
brew update
brew upgrade qwikgit
```

## How This Tap Works

QwikGit consists of two separate repositories:

| Repository | Responsibility |
|---|---|
| [qwikgit-core](https://github.com/andrewalevin/qwikgit-core) | CLI source code and GitHub Releases |
| [homebrew-qwikgit](https://github.com/andrewalevin/homebrew-qwikgit) | Homebrew Formula and distribution |

The Homebrew Formula is maintained separately from the core application.

When a new version of QwikGit Core is published, GitHub Actions automatically updates the Homebrew Formula with the corresponding release archive, version, and SHA256 checksum.

This keeps Homebrew distribution synchronized with the core project releases.

## Repository Structure

```text
homebrew-qwikgit/
├── Formula/
│   └── qwikgit.rb
├── Formula.template.rb
└── README.md
```

## Links

- [QwikGit Core](https://github.com/andrewalevin/qwikgit-core)
- [Core Releases](https://github.com/andrewalevin/qwikgit-core/releases)
- [Homebrew Tap](https://github.com/andrewalevin/homebrew-qwikgit)
- [Homebrew Formula](https://github.com/andrewalevin/homebrew-qwikgit/blob/main/Formula/qwikgit.rb)

## License

MIT License.