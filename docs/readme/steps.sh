#!/usr/bin/env bash
# Every command shown in README.md, in page order.
# scripts/docs/README.md describes the format.

# tag::ferrosa[]
brew install ferrosadb/tap/ferrosa
# end::ferrosa[]

# tag::serve[]
FERROSA_CONFIG="$(brew --prefix)/etc/ferrosa/ferrosa.example.toml" ferrosa
# end::serve[]

# tag::ready[]
curl -fs --retry 30 --retry-delay 1 --retry-connrefused -w '\n' http://127.0.0.1:9090/readyz
# end::ready[]

# tag::status[]
printf 'ferrosa_admin\n' | ferrosa-ctl --username ferrosa_admin --password-stdin status
# end::status[]

# tag::memory[]
brew install ferrosadb/tap/ferrosa-memory
mkdir -p ~/.ferrosa-memory/config
cp -i "$(brew --prefix)/share/ferrosa-memory/ferrosa-memory.example.toml" ~/.ferrosa-memory/config/ferrosa-memory.toml
# end::memory[]

# tag::memory-version[]
fmem --version
# end::memory-version[]

# tag::forge[]
brew install ferrosadb/tap/forge
# end::forge[]

# tag::forge-version[]
frg --version
# end::forge-version[]

# tag::upgrade[]
brew update
brew upgrade ferrosadb/tap/ferrosa ferrosadb/tap/ferrosa-memory ferrosadb/tap/forge
# end::upgrade[]

# tag::uninstall[]
brew uninstall ferrosa ferrosa-memory forge
brew untap ferrosadb/tap
# end::uninstall[]
