# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }

# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:git:*' formats '[%b]'
 
# Set up the prompt (with git branch name)
setopt PROMPT_SUBST
export PROMPT='%F{yellow}${vcs_info_msg_0_}%f %F{green}%~%f $ '

# bun completions
[ -s "/Users/paul/.bun/_bun" ] && source "/Users/paul/.bun/_bun"

# heroku autocomplete setup
HEROKU_AC_ZSH_SETUP_PATH=/Users/paul/Library/Caches/heroku/autocomplete/zsh_setup && test -f $HEROKU_AC_ZSH_SETUP_PATH && source $HEROKU_AC_ZSH_SETUP_PATH;

# Initialize direnv
if type direnv &>/dev/null; then
  eval "$(direnv hook zsh)"
fi

# Shell aliases
alias x='bundle exec'
alias prt='PARALLEL_WORKERS=8 bundle exec rails test'
alias gs='git status '
alias gcom='git checkout main'
alias bunl='bundle'
alias gb='git --no-pager branch -l --sort=committerdate'
alias nq='NetworkQuality'
