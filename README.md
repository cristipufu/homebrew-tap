# Cristi Pufu's Homebrew tap

A shared Homebrew tap for software maintained by [cristipufu](https://github.com/cristipufu).
Each package points to the releases in its own upstream repository.

| Package | Description | Upstream |
| --- | --- | --- |
| `acpee` | MCP coordinator for ACP coding agents | [cristipufu/acpee](https://github.com/cristipufu/acpee) |
| `graveyard` | Coding-agent coordinator for Ghostty | [cristipufu/graveyard](https://github.com/cristipufu/graveyard) |
| `strata-files` | Native macOS file manager | [cristipufu/strata-files](https://github.com/cristipufu/strata-files) |

## Install acpee

```sh
brew install cristipufu/tap/acpee
acpee profiles
acpee profiles claude
acpee profiles claude --model "Opus 5.5"  # If listed by your adapter
```

Attach `acpee stdio` to your coordinator’s MCP configuration. The formula installs private Codex and Claude ACP adapters for macOS and Linux on Apple Silicon/ARM64 and x86_64. Each adapter launches the coding CLI already on your daemon’s `PATH`. Install, sign in to, and update those CLIs independently. The other acpee profiles also use their installed CLI.

Run `acpee profiles` to see the selected paths or a missing executable’s setup instructions. Set `CODEX_PATH` or `CLAUDE_CODE_EXECUTABLE` in the daemon environment to select a specific CLI.

## Install Graveyard

```sh
brew install cristipufu/tap/graveyard
graveyard setup --dry-run
graveyard setup
```

Requires macOS, Ghostty 1.4+, and zsh or bash. Homebrew builds this version from
source. The **Update Graveyard** workflow checks upstream stable releases hourly
and can be run manually. It builds from checksummed source, tests setup and
uninstall with a disposable HOME, then publishes a bottle for Apple Silicon on
macOS 26 (Tahoe). That bottle needs no Rust runtime or compiler. Other
configurations keep building from source.

Setup installs shell and agent hooks and the login helper. Open a new Ghostty
tab afterward and allow Automation access if prompted. Check capture with
`graveyard status`.

Graveyard uses Homebrew's stable executable path and picks up upgrades:

```sh
brew update
brew upgrade graveyard
```

Remove account integration before uninstalling the formula:

```sh
graveyard uninstall
brew uninstall graveyard
```

Saved sessions are retained. The workflow uses this tap's `GITHUB_TOKEN`; no
Apple signing credentials or cross-repository token are needed.

## Install Strata Files

Install [Strata Files](https://stratafiles.app/) using Homebrew:

```sh
brew install --cask cristipufu/tap/strata-files
```

Requires an Apple silicon Mac running macOS 26 (Tahoe) or later. Starting with 0.9.0, Homebrew installs
`Strata Files.app` and links the `stratafiles` command. Run `stratafiles --help` to see its options.
Earlier versions install `Strata.app` and `strata`. Homebrew redirects the previous cask name
`cristipufu/tap/strata` to `cristipufu/tap/strata-files`.

If Homebrew asks you to trust the renamed cask, review [the cask](Casks/strata-files.rb) and run
`brew trust --cask cristipufu/tap/strata-files`. Then retry the install or upgrade.

You can also add the tap before installing:

```sh
brew tap cristipufu/tap
brew install --cask strata-files
```

If you already installed Strata Files manually, Homebrew refuses to overwrite it. An identical copy of the same release
can be adopted with `brew install --cask --adopt cristipufu/tap/strata-files`.

## Updates

For the 0.9.0 rename, let Homebrew update both the app and the command. Leave the old file manager at
its installed path until the upgrade finishes. If you already moved it, check that another app hasn't
taken its place before you run the upgrade.

```sh
brew update
brew upgrade --cask --greedy cristipufu/tap/strata-files
```

Update scripts to use `stratafiles` and links to use `stratafiles://`. The old names can belong to another app.

The **Update Strata Files** workflow checks the latest stable [GitHub release](https://github.com/cristipufu/strata-files/releases/latest)
hourly and can also be run manually from Actions. GitHub may delay scheduled runs; the tap updates after a successful run.
It verifies the downloaded DMG against the release's `SHA256SUMS.txt`, checks the cask and tests installation before
committing the new version. It uses this repository's `GITHUB_TOKEN`; no additional secrets are required.

Only stable `vX.Y.Z` releases are accepted. Older versions and prereleases cannot replace the current cask. The cask
uses a versioned download URL and checksum. Release downloads remain hosted in the Strata Files repository.

## Uninstall

```sh
brew uninstall --cask strata-files
```

This removes the app and Homebrew's CLI link. Application preferences, saved state and credentials are retained.

## Development

Add macOS application definitions under `Casks/` and source-built command-line packages under `Formula/`.
Document each new package in the table above. Keep release URLs, checksums, platform requirements and update
workflows specific to each package's upstream repository. The Strata Files scripts and workflows provide checks
and release updater; future packages can have independent workflows.

```sh
python3 -m unittest discover -s tests
python3 scripts/update-strata.py
brew style --cask cristipufu/tap/strata-files
brew audit --cask --online cristipufu/tap/strata-files
brew livecheck --cask cristipufu/tap/strata-files
```
