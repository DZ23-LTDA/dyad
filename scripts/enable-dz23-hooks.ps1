$ErrorActionPreference = 'Stop'

$repo = (git rev-parse --show-toplevel)
if ($LASTEXITCODE -ne 0 -or -not $repo) {
  throw 'Execute este script dentro do checkout Git do produto.'
}
$repo = $repo.Trim()

git -C $repo config --local core.hooksPath .githooks
$configExit = $LASTEXITCODE
$configured = (git -C $repo config --local --get core.hooksPath).Trim()
if ($configExit -ne 0 -or $LASTEXITCODE -ne 0 -or $configured -ne '.githooks') {
  throw "core.hooksPath não foi configurado corretamente: $configured"
}

Write-Output "core.hooksPath=$configured"
