# dsh-phone-pack

手机端 DSH 可直接安装的 **Cordis 组合包（bundle）**。

## 装法

DSH → 插件 → 编辑 → Git 仓库，填：

```
https://github.com/yang-yi-star/dsh-phone-pack
```

装完重启，新会话的预设列表里就会出现「黑塔女士」。

## 它到底装了什么

一个预设 `herta-madam`，内含：

- 人格前缀（黑塔的身份、说话方式、情绪、底线）—— 占全文九成
- 工具集：文件读写与检索、后台任务与定时、技能库、目标、计划模式、压缩、子代理与工作流、联网、交付、插件管理权
- `tool-bash` / `tool-pwsh` 按平台自动二选一（`!!js` 条件）

## 上一版为什么报错

报「这个包没有声明组合包，不能作为插件管理」是因为仓库根目录缺 `dsh.bundle` 字段。DSH 不把普通仓库当插件，必须看到：

```json
"dsh": { "bundle": { "patch": "./cordis.patch.yml" } }
```

现已补上，`cordis.patch.yml` 自本机在用的 `@local/dsh-herta-madam-preset` 原样搬运，逐行校过。

## 这里没有的东西（bundle 机制装不了）

- **插件本体与资产**：bundle 只能声明“挂载哪些插件”，不能把别的包的代码和图片搬进来。
- **VIP 人设**：`~/.dsh/vip-mode` + Roost·QQ 那套是带代码的插件加数据文件，不是 bundle。
- **密钥**：一条都没有。

上述三样在离线包 `DSH手机包.zip`（12.61 MB / 313 文件）里，靠 `install.sh` 落盘。

## 风险提示

预设引用的都是 `@deepseek-ai/dsh-*` 核心包。若手机端 DSH 版本与本机不同，个别包名可能不存在，那时预设会加载失败——把报错文字发我，我按你那边的版本改。
