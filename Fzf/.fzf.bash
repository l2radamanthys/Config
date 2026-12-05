# Setup fzf
# ---------
if [[ ! "$PATH" == */home/ricardo/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/home/ricardo/.fzf/bin"
fi

eval "$(fzf --bash)"
