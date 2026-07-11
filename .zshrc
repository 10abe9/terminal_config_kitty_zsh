export EDITOR=nvim
export VISUAL=nvim

HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

setopt SHARE_HISTORY
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

source /usr/share/doc/fzf/examples/key-bindings.zsh
source /usr/share/doc/fzf/examples/completion.zsh

source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

alias ll='eza -lah --icons'
alias ls='eza --icons'
alias cat='batcat'
alias grep='rg'

alias gst='git status'
alias gco='git checkout'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'

alias c='clear'
alias e='exit'

alias wgup='sudo wg-quick up wg0'
alias wgdown='sudo wg-quick down wg0'

ide() {
  local session="dev"

  # убиваем старую сессию (чтобы не было мусора)
  tmux kill-session -t "$session" 2>/dev/null

  # создаём новую
  tmux new-session -d -s "$session" -c "$PWD"

  # 1. left pane = yazi
  tmux send-keys -t "$session" "yazi" C-m

  # 2. split right = lazygit
  tmux split-window -h -t "$session" -c "$PWD"
  tmux send-keys -t "$session" "lazygit" C-m

  # 3. back to left, split bottom = nvim
  tmux select-pane -t 0
  tmux split-window -v -t "$session" -c "$PWD"
  tmux send-keys "nvim ." C-m

  # layout fix
  tmux select-layout -t "$session" main-vertical

  tmux attach -t "$session"
}

bindkey "\e[1;5C" forward-word
bindkey "\e[1;5D" backward-word

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
