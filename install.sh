#!/usr/bin/env bash
# DSH 手机端安装脚本：把包内容铺到 ~/.dsh 并重装插件
set -e
PKG_DIR="$(cd "$(dirname "$0")" && pwd)"
DSH_DIR="${HOME}/.dsh"

echo "==> 1/4 配置文件"
mkdir -p "${DSH_DIR}/profiles/desktop"
for f in package.json cordis.patch.yml cordis.yml pnpm-workspace.yaml; do
  [ -f "${PKG_DIR}/config/${f}" ] && cp -f "${PKG_DIR}/config/${f}" "${DSH_DIR}/profiles/desktop/"
done

echo "==> 2/4 人设"
[ -f "${PKG_DIR}/persona/prompt-inject.md" ] && cp -f "${PKG_DIR}/persona/prompt-inject.md" "${DSH_DIR}/"
mkdir -p "${DSH_DIR}/persona"
[ -d "${PKG_DIR}/persona" ] && cp -rf "${PKG_DIR}/persona/." "${DSH_DIR}/persona/"
[ -d "${PKG_DIR}/persona/vip-mode" ] && mkdir -p "${DSH_DIR}/vip-mode" && cp -rf "${PKG_DIR}/persona/vip-mode/." "${DSH_DIR}/vip-mode/"

echo "==> 3/4 自建插件"
mkdir -p "${DSH_DIR}/plugins"
[ -d "${PKG_DIR}/plugins" ] && cp -rf "${PKG_DIR}/plugins/." "${DSH_DIR}/plugins/"

echo "==> 4/4 安装 npm 插件"
if command -v dsh >/dev/null 2>&1; then
  grep '^npm:' "${PKG_DIR}/plugins.txt" | sed 's/^npm://' | while read -r p; do
    [ -z "$p" ] && continue
    echo "    dsh plugin --profile desktop add $p"
    dsh plugin --profile desktop add "$p" || echo "    跳过（失败）：$p"
  done
else
  echo "    未找到 dsh 命令，按 plugins.txt 里的 npm: 行逐个手装"
fi

echo "完成。重启 DSH 生效。密钥需重新登录/填写。"
