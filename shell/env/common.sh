export FZF_DEFAULT_OPTS='--height=40% --layout=reverse'
export XDG_CONFIG_HOME=~/.config

export GOBIN="$HOME/.go/bin"
export PATH="$PATH:$(go env GOPATH)/bin:$(go env GOBIN)"
export PATH="$PATH:$(npm config get prefix)/bin"

export TELEPORT_HOME="$XDG_CONFIG_HOME/teleport"

export NIXPKGS_ALLOW_UNFREE=1

export PATH="$PATH:$HOME/nix/result/bin"

export ANTHROPIC_MODEL="claude-opus-4-8"

export AGY_CLI_DISABLE_AUTO_UPDATE=true
