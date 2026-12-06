$ErrorActionPreference = "Stop"

$root = git rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) {
  throw "Run this script from inside the repository."
}

git -C $root config core.hooksPath .githooks
if ($LASTEXITCODE -ne 0) {
  throw "Could not configure the Git hooks directory."
}

Write-Host "Installed the repository hooks from .githooks/."

