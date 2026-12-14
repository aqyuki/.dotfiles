set --global --export XDG_CONFIG_HOME $HOME/.config
set --global --export XDG_CACHE_HOME $HOME/.cache
set --global --export XDG_DATA_HOME $HOME/.local/share
set --global --export XDG_STATE_HOME $HOME/.local/state
set --global --export XDG_BIN_HOME $HOME/.local/bin

fish_add_path $XDG_BIN_HOME

# homebrew
set --global --export HOMEBREW_NO_ANALYTICS 1
set --global --export HOMEBREW_NO_AUTO_UPDATE 1
set --global --export HOMEBREW_NO_ENV_HINTS 1
fish_add_path --prepend /opt/homebrew/bin
fish_add_path --prepend /opt/homebrew/sbin

# gpg
set --global --export GPG_TTY (tty)
set --global --export SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
gpgconf --launch gpg-agent

# fzf
set --global --export FZF_DEFAULT_OPTS "--height 50% --layout reverse --border rounded"

# ghq
set --global --export GHQ_ROOT $HOME/projects

# git-wt
git wt --init fish | source

# Go
set --global --export GOPATH $HOME/go
set --global --export GOBIN $GOPATH/bin
fish_add_path $GOBIN

# Rust
source "$HOME/.cargo/env.fish"

# mise
mise activate fish | source

# safe-chain
source $HOME/.safe-chain/scripts/init-fish.fish

# starship
starship init fish | source

# abbr
abbr --add --global lg lazygit
abbr --add --global wt cd-wt
abbr --add --global ghqc ghq-clone
abbr --add --global proot 'cd (git rev-parse --show-toplevel)'
abbr --add --global --command git pf 'push --force-if-includes  --force-with-lease'

# key binding
bind \cg __fzf_select_repository
