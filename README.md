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

`./bin/dotly add "$HOME/.bashrc"` backs up a regular file in `backups/`, moves it into `files/`, and creates a symlink at the original path. Both directories use the basename, so names must be unique. Existing links and occupied paths are rejected. After an interrupted install, check the retained backup before retrying.
