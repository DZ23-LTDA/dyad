$ErrorActionPreference = 'Stop'

$repo = (git rev-parse --show-toplevel)
if ($LASTEXITCODE -ne 0 -or -not $repo) {
  throw 'Execute este script dentro do checkout Git do produto.'
}
$repo = $repo.Trim()

$hook = Join-Path $repo '.githooks/pre-push'
$hooksPath = Join-Path $repo '.githooks'
if (-not (Test-Path -LiteralPath $hook -PathType Leaf)) {
  throw "Hook não encontrado: $hook"
}

$existing = git -C $repo config --local --get core.hooksPath
$existingExit = $LASTEXITCODE
if ($existingExit -eq 0 -and $existing -and $existing.Trim() -ne '.githooks' -and $existing.Trim() -ne $hooksPath) {
  throw "core.hooksPath local existente não será sobrescrito: $($existing.Trim())"
}

git -C $repo config --local core.hooksPath $hooksPath
$configExit = $LASTEXITCODE
$configuredRaw = git -C $repo config --local --get core.hooksPath
$configuredReadExit = $LASTEXITCODE
$configured = if ($configuredRaw) { $configuredRaw.Trim() } else { '' }
if ($configExit -ne 0 -or $configuredReadExit -ne 0 -or $configured -ne $hooksPath) {
  throw "core.hooksPath não foi configurado corretamente: $configured"
}

git -C $repo remote get-url upstream 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
  throw 'Remote upstream não está configurado; recusa criar configuração fantasma.'
}
$pushUrl = git -C $repo config --local --get remote.upstream.pushurl
$pushUrlReadExit = $LASTEXITCODE
$pushUrlValue = if ($pushUrl) { ($pushUrl | Select-Object -First 1).Trim() } else { '' }
if ($pushUrlReadExit -eq 0 -and $pushUrlValue -and $pushUrlValue -ne 'no_push') {
  throw "remote.upstream.pushurl existente não será sobrescrito: $pushUrlValue"
}
if (-not $pushUrlValue) {
  git -C $repo config --local remote.upstream.pushurl no_push
  $pushUrlSetExit = $LASTEXITCODE
  $pushUrlValue = (git -C $repo config --local --get remote.upstream.pushurl).Trim()
  $pushUrlReadExit = $LASTEXITCODE
} else {
  $pushUrlSetExit = 0
}
if ($pushUrlSetExit -ne 0 -or $pushUrlReadExit -ne 0 -or $pushUrlValue -ne 'no_push') {
  throw "remote.upstream.pushurl não foi protegido: $pushUrlValue"
}

Write-Output "core.hooksPath=$configured remote.upstream.pushurl=$pushUrlValue"
