#!/usr/bin/env bash
hello() {
  case "${1:-hello}" in
    hello) echo "Bonjour du Lab – version Hello" ;;
    goodbye) echo "Au revoir du Lab – version Goodbye" ;;
    *) echo "Usage: hello.sh [hello|goodbye]" >&2; return 2 ;;
  esac
}

if [[ $BASH_SOURCE == "$0" ]]; then
  hello "$@"
fi
