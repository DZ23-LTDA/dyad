$ErrorActionPreference = 'Stop'

$repo = (git rev-parse --show-toplevel).Trim()
if (-not $repo) {
  throw 'Execute este script dentro do checkout Git do produto.'
}

git -C $repo config --local core.hooksPath .githooks
$configured = (git -C $repo config --local --get core.hooksPath).Trim()
if ($configured -ne '.githooks') {
  throw "core.hooksPath não foi configurado corretamente: $configured"
}

Write-Output "core.hooksPath=$configured"
