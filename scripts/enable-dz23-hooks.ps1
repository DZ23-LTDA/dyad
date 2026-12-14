$ErrorActionPreference = 'Stop'

$repo = (git rev-parse --show-toplevel)
if ($LASTEXITCODE -ne 0 -or -not $repo) {
  throw 'Execute este script dentro do checkout Git do produto.'
}
$repo = $repo.Trim()

$existing = git -C $repo config --local --get core.hooksPath
$existingExit = $LASTEXITCODE
if ($existingExit -eq 0 -and $existing -and $existing.Trim() -ne '.githooks') {
  throw "core.hooksPath local existente não será sobrescrito: $($existing.Trim())"
}

git -C $repo config --local core.hooksPath .githooks
$configExit = $LASTEXITCODE
$configuredRaw = git -C $repo config --local --get core.hooksPath
$configuredReadExit = $LASTEXITCODE
$configured = if ($configuredRaw) { $configuredRaw.Trim().TrimEnd([char[]]('/\\')) } else { '' }
if ($configExit -ne 0 -or $configuredReadExit -ne 0 -or $configured -ne '.githooks') {
  throw "core.hooksPath não foi configurado corretamente: $configured"
}

git -C $repo config --local remote.upstream.pushurl no_push
$pushUrlExit = $LASTEXITCODE
$pushUrl = (git -C $repo config --local --get remote.upstream.pushurl)
$pushUrlReadExit = $LASTEXITCODE
$pushUrlValue = if ($pushUrl) { $pushUrl.Trim() } else { '' }
if ($pushUrlExit -ne 0 -or $pushUrlReadExit -ne 0 -or $pushUrlValue -ne 'no_push') {
  throw "remote.upstream.pushurl não foi protegido: $pushUrl"
}

Write-Output "core.hooksPath=$configured remote.upstream.pushurl=$pushUrlValue"
