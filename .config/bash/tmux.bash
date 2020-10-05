if [[ ! -n $TMUX ]] && is_login_shell; then
  ID="`tmux list-sessions`"

  if [[ -z "$ID" ]]; then
    tmux new-session
  fi

  create_new_session="Create New Session"

  if [[ -n "$ID" ]]; then
    ID="${create_new_session}\n$ID"
  else
    ID="${create_new_session}"
  fi

  ID="`echo -e "$ID" | fzf | cut -d: -f1`"

  if [[ "$ID" = "${create_new_session}" ]]; then
    tmux new-session
  elif [[ -n "$ID" ]]; then
    tmux attach-session -t "$ID"
  else
    :
  fi
fi
