#!/bin/bash

function droplet() {
  ssh root@159.89.48.173
}

function print_my_input() {
  echo 'Your input: ' $1
}

function personal() {
  cd "$HOME/personal"
}
