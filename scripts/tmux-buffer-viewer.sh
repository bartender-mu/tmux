#!/bin/bash

# List buffers with fzf and show selected one
selected_buffer=$(tmux list-buffers -F '#{buffer_index}: #{buffer_size} bytes: #{buffer_sample}' | sed 's/^/▼ /' | fzf --reverse --prompt="Select buffer: ")

if [ -n "$selected_buffer" ]; then
  buffer_index=$(echo "$selected_buffer" | awk -F: '{print $1}')
  echo "Buffer $buffer_index content:"
  tmux show-buffer -b "$buffer_index"
  echo ""
  read -p "Press Enter to close..."
fi
