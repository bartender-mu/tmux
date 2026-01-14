#!/bin/bash

# List buffers and select one to show in a floating window
selected_buffer=$(tmux list-buffers -F 'BUFFER:#{buffer_index} #{buffer_size} bytes: #{buffer_sample}' | sed 's/^BUFFER:/▼ /' | fzf --reverse)

if [ -n "$selected_buffer" ]; then
  buffer_index=$(echo "$selected_buffer" | awk '{print $2}')

  # Create a temp session to show the buffer content
  temp_session="_popup_buffer_show"
  if ! tmux has -t "$temp_session" 2>/dev/null; then
    tmux new-session -d -s "$temp_session" "tmux show-buffer -b $buffer_index && read -p 'Press Enter to close...'"
  fi

  # Attach in a popup floating window
  tmux display-popup -E -w 60% -h 40% "tmux attach-session -t $temp_session"

  # Clean up after (optional: kill session after detach)
  tmux wait-for -S buffer_show_done
  tmux kill-session -t "$temp_session"
fi
