# Dotly

A Bash CLI for managing dotfiles. Run `init` to create the storage directories and config file. Set `DOTLY_HOME` to override the default storage path of `~/.dotly`.

## Usage

```bash
./bin/dotly --help
./bin/dotly --version
./bin/dotly init
./bin/dotly status
```

`status` checks `files/`, `backups/` and `config` without creating or changing them. It exits with 0 when all three are healthy and 1 if any are missing or invalid.
