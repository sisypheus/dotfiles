# Path to oh-my-zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
  git
  zsh-autosuggestions
)

# Source oh-my-zsh if installed
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# Aliases
alias pip="pip3"
alias python="python3"
alias code="/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/code"
alias grep="ripgrep"

# asdf version manager
if [ -f "$HOME/.asdf/asdf.sh" ]; then
  . "$HOME/.asdf/asdf.sh"
fi

# Add local bin installed by pipx or user-local scripts
export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# Homebrew bin (on Apple Silicon and Intel)
if [ -d "/opt/homebrew/bin" ]; then
  export PATH="/opt/homebrew/bin:$PATH"
elif [ -d "/usr/local/bin" ]; then
  export PATH="/usr/local/bin:$PATH"
fi

# nvm (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
  \. "$NVM_DIR/nvm.sh"
fi
if [ -s "$NVM_DIR/bash_completion" ]; then
  \. "$NVM_DIR/bash_completion"
fi

# Starship
export STARSHIP_CONFIG=~/.config/starship/starship.toml
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Bash completion for terraform (check if terraform exists)
if command -v terraform >/dev/null 2>&1 && [ -x "/opt/homebrew/bin/terraform" ]; then
  autoload -U +X bashcompinit && bashcompinit
  complete -o nospace -C /opt/homebrew/bin/terraform terraform
fi

# Added by Windsurf
export PATH="/Users/theopoette/.codeium/windsurf/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/theopoette/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Added by Antigravity IDE
export PATH="/Users/theopoette/.antigravity-ide/antigravity-ide/bin:$PATH"
