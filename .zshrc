export CPLUS_INCLUDE_PATH="$HOME/Github/ac-library:$CPLUS_INCLUDE_PATH"
export LDFLAGS="-L/opt/homebrew/opt/readline/lib -L/opt/homebrew/opt/libiconv/lib"
export CPPFLAGS="-I/opt/homebrew/opt/readline/include -I/opt/homebrew/opt/libiconv/include"
export LIBS="-liconv"
export optflags="-O2 -fno-fast-math -ggdb3"

export EDITOR=nvim

# color for tig and etc
export TERM=xterm-256color

# gitのブランチ名を常に表示する
autoload -Uz vcs_info
precmd() { vcs_info  }
setopt prompt_subst
PROMPT='%1~ ${vcs_info_msg_0_}%# '
zstyle ':vcs_info:git:*' formats '(%b)'

# エイリアス
alias gs='git status'
alias gb='git branch'
alias npm='echo use pnpm'
if [[ "$OSTYPE" == linux* ]]; then
  alias ls='ls --color=auto'
  alias suspend='systemctl suspend'
else
  alias ls='ls -G'
fi

# mise
eval "$(mise activate zsh)"

# fzf
source <(fzf --zsh)

bindkey -e

# tmux
if [[ -z "$TMUX" ]]; then
  tmux attach-session -t main || tmux new-session -s main
fi
