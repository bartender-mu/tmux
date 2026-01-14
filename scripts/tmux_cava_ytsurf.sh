#!/usr/bin/env bash

# Create right pane (35%) and capture its id
right_pane=$(tmux split-window -h -p 35 -P -F "#{pane_id}")

# Start cava in top-right pane
tmux send-keys -t "$right_pane" "cava" C-m

# Split right pane vertically and capture bottom pane id
bottom_pane=$(tmux split-window -v -p 60 -t "$right_pane" -P -F "#{pane_id}")

# Start ytsurf in bottom-right pane
tmux send-keys -t "$bottom_pane" "ytsurf" C-m

# Return focus to the left pane
tmux select-pane -L
