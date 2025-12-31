#!/usr/bin/env bash

vm_host="fedora"

local_socket="/tmp/nvim-$vm_host.sock"
remote_socket="/tmp/nvim.sock"

cleanup_local_socket() {
  lsof -t "$local_socket" 2>/dev/null | xargs -r kill 2>/dev/null
  rm -f "$local_socket"
}

cleanup_remote_socket() {
  ssh "lucatrazzi@$vm_host" "rm -f $remote_socket"
  ssh "lucatrazzi@$vm_host" "pkill -f 'nvim --headless --listen $remote_socket'"
  # ssh "lucatrazzi@$vm_host" "lsof -t $remote_socket 2>/dev/null | xargs -r kill 2>/dev/null; rm -f $remote_socket"
}

cleanup() {
  echo "Cleaning up..."
  cleanup_local_socket
  cleanup_remote_socket
  exit 0
}

trap cleanup SIGINT SIGTERM

cleanup_local_socket
cleanup_remote_socket

echo "Start socket forwarding in background"
ssh -f -N -L "$local_socket:$remote_socket" "lucatrazzi@$vm_host"

echo "Start nvim headless on remote"
ssh "lucatrazzi@$vm_host" "zsh -l -c 'nvim --headless --listen $remote_socket'" &
nvim_pid=$!

sleep 1

echo "Starting neovide"
neovide --server="$local_socket"

wait $nvim_pid
