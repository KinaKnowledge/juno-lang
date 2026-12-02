#!/usr/bin/env bash
# Seedling Environment Build 
# (c) 2023 Kina
# MIT License

# Errors raised while loading the build are caught here so the script exits
# non-zero. Otherwise the REPL swallows them and the caller sees success.
cat <<EOI | lib/juno
(try
  (progn
    (import "src/core-ext.lisp")
    (import "pkg/save_browser_env.juno")
    (exit 0))
  (catch Error (e)
    (progn
      (console.error "Seedling environment build failed:" e)
      (exit 1))))
EOI

if [ $? -ne 0 ]; then
  echo "Seedling environment build failed" >&2
  exit 1
fi

