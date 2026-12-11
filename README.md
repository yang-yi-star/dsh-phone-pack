# DSH 手机端安装包

配置 + 黑塔人设 + VIP 人设 + 自建插件本体，一条命令装完。

## 一条命令装

**Linux / macOS / 安卓终端（Termux）**

```bash
curl -L https://aka.doubaocdn.com/s/ySzFdSYZAU -o dshpack.zip \
  && unzip -o dshpack.zip -d dshpack \
  && bash dshpack/install.sh
```

**Windows PowerShell 7**

```powershell
iwr https://aka.doubaocdn.com/s/ySzFdSYZAU -OutFile dshpack.zip
Expand-Archive dshpack.zip -DestinationPath dshpack -Force
pwsh -File dshpack\install.ps1
```

## 包里有什么

| 目录 | 内容 |
|---|---|
| `plugins.txt` | 41 条插件清单：21 个 npm 下载地址 + 20 个本地自带 |
| `config/` | package.json、cordis.patch.yml、cordis.yml、pnpm-workspace.yaml |
| `persona/` | prompt-inject.md（人格注入）、herta/（黑塔 preset）、vip-mode/（VIP 人设）、roost-vip-unbound/ |
| `plugins/` | 11 个自建插件本体（不含 node_modules） |
| `install.sh` / `install.ps1` | 一键铺设脚本 |

体积 12.61 MB，313 个文件。SHA256：`FDA7339EB8B31B5D7010F593E59B79CD498E58EC317E1D0C86822C57099CE53A`

## 不含什么（都是有意的）

- **node_modules**：npm 插件由 `dsh plugin add` 现装；自建插件装完要在各自目录 `pnpm install`。
- **密钥**：一条都没有，全被替换成 `***STRIPPED***`。登录和填 key 自己来。
- **bot（dsh-aurabot-qq）**：你说手机上已有。
- **skills 目录**：42 个技能共 295 个文件，没放进来；要的话我另外出一个。

## 装完要做的

1. 重启 DSH（预设和插件都是启动时加载）。
2. 新开会话，预设列表里选「黑塔女士」。
3. 重新登录 / 填 API key（AGNES、ARK、DeepSeek、PowerFocus、QQ/微信各有各的）。

## 已知限制

- 插件依赖里有 `@rolldown/binding-win32-x64-msvc`、`@yuku-parser/binding-win32-x64` 这类 Windows 原生模块，**安卓端加载不了**，这几个插件的功能在手机上会哑。
- `dsh-tokenbank` 在原 profile 里就是「有 bundle 没依赖」的状态，装了大概率不生效。
- 直链有时效，失效的话重新出一份即可。
