#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p OMAStatements
p=OMAStatements/S_oeis_a359663.lean
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/d79f102aee2eed7c62cf5ec50e555f2f58f82448/statements/oeis-a359663.lean -o "$p"
printf '%s  %s\n' 75ea3920aa4ef5de686946b9df89afab82d0359c90795e987ae2cf39417a49e1 "$p" | sha256sum -c -
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean -o OMAStatements/S_oeis_a359663.olean "$p"
lean oeis-a359663.lean
