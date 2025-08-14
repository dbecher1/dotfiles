
# Keep 1000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

# Dan stuf!!

# aliases
alias py='python3'
alias pyrun=". venv/bin/activate"
alias pyinit='python3 -m venv venv && touch activate.sh && echo "#!/bin/bash\n. venv/bin/activate" > activate.sh && chmod +x activate.sh && . venv/bin/activate'

love.init() {
  python3 ~/Documents/Code/templates/main.py love2d
}

# Path and etc
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
eval "$(starship init zsh)"
