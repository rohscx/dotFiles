# === Shell defaults ===
export EDITOR=vim
export VISUAL=vim
set -o vi

# === History ===
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# === Navigation ===
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lAh --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'
alias grep='grep --color=auto'

# === Git ===
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline -20'
alias gp='git pull'
alias gc='git commit'
alias gb='git branch'

# === Terraform ===
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfv='terraform validate'
alias tfd='terraform destroy'
alias tfo='terraform output'

# === Python ===
alias py='python3'
alias venv='python3 -m venv'
alias activate='source ./venv/bin/activate'

# === Misc ===
alias cls='clear'
alias path='echo $PATH | tr ":" "\n"'
alias ports='ss -tlnp'
alias myip='curl -s ifconfig.me'

# === Prompt ===
PS1='\[\033[01;32m\]\u\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 " (%s)" 2>/dev/null)\$ '
