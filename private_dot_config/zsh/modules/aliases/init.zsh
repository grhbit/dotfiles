alias reload='exec zsh -l'
alias gc='git commit --verbose'
alias gst='git status'
alias -g ...='../..'
alias -g ....='../../..'

if (( $+commands[eza] )); then
  alias ls='eza --time-style long-iso'
  alias ll='eza --time-style long-iso -l'
  alias la='eza --time-style long-iso -lbhHigmuSa'
fi
