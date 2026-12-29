# Homebrew packages for Ferrosa

[Homebrew](https://brew.sh) formulae for the open source tools of
[Ferrosa](https://www.ferrosa.ai).

| Formula | Installs | What it is |
| --- | --- | --- |
| `ferrosa` | `ferrosa`, `ferrosa-ctl` | [Ferrosa Database](https://github.com/ferrosadb/ferrosa), which speaks CQL, SQL, Cypher and SPARQL |
| `ferrosa-memory` | `ferrosa-memory-mcp`, `fmem` | [Ferrosa Memory](https://github.com/ferrosadb/ferrosa-memory), a memory for coding agents that is stored in the database |
| `forge` | `frg` | [Forge](https://github.com/ferrosadb/forge), command-line and agent tools for working on code |

You need macOS on Apple silicon, or Linux on x86-64 or arm64. Intel Macs are not
supported. Install only what you want: `forge` works without the other two, and
`ferrosa-memory` needs a Ferrosa database.

Use the full names below. A short name such as `forge` can mean another package.

## Ferrosa Database

<!-- step: readme#ferrosa -->
```bash
brew install ferrosadb/tap/ferrosa
```

Homebrew installs the programs but does not start the database. Open a second
terminal and start it there. It keeps running and prints its log. It accepts
connections from this computer only and stores its data in `~/.ferrosa/data`.

<!-- step: readme#serve role=long-running terminal=second -->
```bash
FERROSA_CONFIG="$(brew --prefix)/etc/ferrosa/ferrosa.example.toml" ferrosa
```

In the first terminal, check that it is ready.

<!-- step: readme#ready -->
```bash
curl -fs --retry 30 --retry-delay 1 --retry-connrefused -w '\n' http://127.0.0.1:9090/readyz
```

You should see:

<!-- output: readme#ready.txt -->
```text
{"ready":true}
```

Ask for its status. `ferrosa_admin` is the login of a new database, and its
password is the same word.

<!-- step: readme#status -->
```bash
printf 'ferrosa_admin\n' | ferrosa-ctl --username ferrosa_admin --password-stdin status
```

You should see:

<!-- output: readme#status.txt -->
```text
Ferrosa node at 127.0.0.1:9042
Status: UP
Active connections: 1
```

[Getting started](https://www.ferrosa.ai/productdocs/database/getting-started.html)
shows how to create a table and connect a program. The commands there work with
this database too, except those that install it or control its service. If you want
the database to start by itself, use the installer from that page instead of
Homebrew.

## Ferrosa Memory

Install it and create its settings file. The settings connect it to the database
that you started above.

<!-- step: readme#memory -->
```bash
brew install ferrosadb/tap/ferrosa-memory
mkdir -p ~/.ferrosa-memory/config
cp -i "$(brew --prefix)/share/ferrosa-memory/ferrosa-memory.example.toml" ~/.ferrosa-memory/config/ferrosa-memory.toml
```

Check that it is there.

<!-- step: readme#memory-version -->
```bash
fmem --version
```

You should see the installed version:

<!-- output: readme#memory.txt -->
```text
fmem 0.59.2
```

If the settings file exists already, `cp` asks before it replaces it. Answer `n`
to keep yours.

The [documentation of Ferrosa Memory](https://www.ferrosa.ai/productdocs/memory/)
shows how to connect your coding agent.

## Forge

<!-- step: readme#forge -->
```bash
brew install ferrosadb/tap/forge
```

Check that it is there.

<!-- step: readme#forge-version -->
```bash
frg --version
```

You should see the installed version:

<!-- output: readme#forge.txt -->
```text
frg 0.22.0-nightly
```

The version can end in `-nightly`. It is still the release that the project marks as
the latest.

The [Forge README](https://github.com/ferrosadb/forge#readme) shows what to do
with it.

## Upgrade

<!-- step: readme#upgrade -->
```bash
brew update
brew upgrade ferrosadb/tap/ferrosa ferrosadb/tap/ferrosa-memory ferrosadb/tap/forge
```

A running program keeps its old version until you restart it. For the database,
press Ctrl+C in the second terminal and run the command there again.

Homebrew installs the release that each project marks as its latest.

## Uninstall

Press Ctrl+C in the second terminal. Then remove the programs in the first.

<!-- step: readme#uninstall stops=second -->
```bash
brew uninstall ferrosa ferrosa-memory forge
brew untap ferrosadb/tap
```

Your data stays in `~/.ferrosa` and `~/.ferrosa-memory`. Delete these folders
only if you no longer need what is stored in them.

## How the formulae stay current

`scripts/sync.sh` writes `Formula/*.rb` from the latest stable releases and their
checksums. Do not edit the formulae. A
[workflow](.github/workflows/sync-formulae.yml) runs the script every hour.

The commands in this file come from `docs/readme/steps.sh`, and CI runs them on
macOS. [scripts/docs/README.md](scripts/docs/README.md) explains how to change
them.
