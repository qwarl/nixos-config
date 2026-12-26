# Yazi Config

Plugins and flavors are managed by `ya pack` (declared in `package.toml`)
and are git-ignored. After cloning the nixos repo, restore them with:

    ya pkg install
The local `craft-office` plugin uses `wordcraft-cli` for documents and
`gridcraft-cli` with `pdftoppm` for spreadsheets.
