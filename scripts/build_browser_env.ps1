#!/usr/bin/env pwsh
# Seedling Environment Build for Powershell
# (c) 2023 Kina
# MIT License

# Errors raised while loading the build are caught here so the script exits
# non-zero. Otherwise the REPL swallows them and the caller sees success.
$BuildLisp = @'
(try
  (progn
    (import "src/core-ext.lisp")
    (import "pkg/save_browser_env.juno")
    (exit 0))
  (catch Error (e)
    (progn
      (console.error "Seedling environment build failed:" e)
      (exit 1))))
'@
$BuildLisp | Out-File ${Home}/.temp-lisp
Get-Content "${Home}/.temp-lisp" | & deno run --allow-all js/juno.js

$RCODE=$LASTEXITCODE

if ($RCODE -ne 0) {
   Write-Error "Seedling environment build failed"
}

# clean up

if (Test-Path -Path "${Home}/.temp-lisp" -PathType Leaf) {
   Remove-Item -Path "${Home}/.temp-lisp"    
}

exit $RCODE

