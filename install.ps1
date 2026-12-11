# DSH 手机端/新机安装脚本（Windows PowerShell 7+）
$ErrorActionPreference = 'Continue'
$pkg = $PSScriptRoot
$dsh = Join-Path $env:USERPROFILE '.dsh'

Write-Host '==> 1/4 配置' -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path (Join-Path $dsh 'profiles\desktop') | Out-Null
foreach ($f in 'package.json','cordis.patch.yml','cordis.yml','pnpm-workspace.yaml') {
  $s = Join-Path $pkg "config\$f"
  if (Test-Path -LiteralPath $s) { Copy-Item -LiteralPath $s -Destination (Join-Path $dsh 'profiles\desktop') -Force }
}

Write-Host '==> 2/4 人设' -ForegroundColor Cyan
$pp = Join-Path $pkg 'persona\prompt-inject.md'
if (Test-Path -LiteralPath $pp) { Copy-Item -LiteralPath $pp -Destination $dsh -Force }
$pd = Join-Path $pkg 'persona'
if (Test-Path -LiteralPath $pd) { Copy-Item -LiteralPath $pd -Destination $dsh -Recurse -Force -ErrorAction SilentlyContinue }
$vm = Join-Path $pkg 'persona\vip-mode'
if (Test-Path -LiteralPath $vm) {
  New-Item -ItemType Directory -Force -Path (Join-Path $dsh 'vip-mode') | Out-Null
  Copy-Item -LiteralPath (Join-Path $vm '*') -Destination (Join-Path $dsh 'vip-mode') -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host '==> 3/4 自建插件' -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path (Join-Path $dsh 'plugins') | Out-Null
$pl = Join-Path $pkg 'plugins'
if (Test-Path -LiteralPath $pl) { Copy-Item -LiteralPath (Join-Path $pl '*') -Destination (Join-Path $dsh 'plugins') -Recurse -Force -ErrorAction SilentlyContinue }

Write-Host '==> 4/4 npm 插件' -ForegroundColor Cyan
$dshCli = 'C:\DDSH\resources\runtime\cli\bin\dsh.cmd'
Get-Content -LiteralPath (Join-Path $pkg 'plugins.txt') -Encoding UTF8 |
  Where-Object { $_ -like 'npm:*' } |
  ForEach-Object {
    $p = $_.Substring(4).Trim()
    if (-not $p) { return }
    Write-Host "    add $p"
    if (Test-Path -LiteralPath $dshCli) { & $dshCli plugin --profile desktop add $p }
  }

Write-Host '完成。重启 DSH 生效；密钥需重新登录/填写。' -ForegroundColor Green
