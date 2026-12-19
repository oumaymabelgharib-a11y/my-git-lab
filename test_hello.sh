#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
source ./hello.sh
[[ $(hello hello) == 'Bonjour du Lab – version Hello' ]]
[[ $(hello goodbye) == 'Au revoir du Lab – version Goodbye' ]]
[[ $(./hello.sh) == "$(hello hello)" ]]
[[ $(./hello.sh goodbye) == "$(hello goodbye)" ]]
status=0
./hello.sh invalid 2>/dev/null || status=$?
[[ $status == 2 ]]
echo '5 tests réussis'
