# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · **🇨🇳 简体中文** · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

一个简洁但信息密集的 **[Claude Code](https://claude.com/claude-code) 状态栏**：只有一个 bash 脚本，除了 `jq` 不需要任何依赖。在一行里显示模型、当前文件夹、git 分支、上下文窗口占用，以及订阅额度的消耗情况。

如果你每天都在用 Claude Code，不用离开会话就能看到还剩多少上下文和额度，免得用到一半突然见底。

作者：[Jindřich Fáborský](https://www.faborsky.com)

## 功能

- 模型和推理强度（`·xhigh`，颜色随强度变化）、当前文件夹（缩短为最后三级）、git 分支，有未提交的改动时显示 `±`。
- `Context:` 十格进度条显示上下文窗口占用，在 50%、70%、90% 时变色。
- `Cache:` 距离会话提示缓存过期的剩余分钟数（订阅下为最后一次回复后 1 小时）。过期后，下一条消息会重新处理整个上下文，消耗多得多的额度。需要 Claude Code 2.1.251 及以上。
- `Limits:` Pro/Max 订阅的 5 小时窗口和每周上限的消耗，以及各自距离重置的剩余时间（`↻2:14`、`↻3d 4h`）。使用 Console API key 时自动隐藏。
- 容错：缺少 `jq` 或输入无效时不会崩溃。不依赖系统语言，支持 macOS、Linux 和 Windows（Git Bash）。

## 快速开始

保存脚本，然后在 `~/.claude/settings.json` 里启用：

```bash
curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/faborsky/claude-code-statusline/main/statusline.sh
chmod +x ~/.claude/statusline.sh
```

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "refreshInterval": 60
  }
}
```

完整文档（环境要求、Windows、自定义、上下文如何计算）为英文：**[README.md](../README.md)**。

## 许可证

MIT · [LICENSE](../LICENSE)

## 作者

[Jindřich Fáborský](https://www.faborsky.com)，来自布拉格的营销人和讲师，教营销人员用 AI 自己做工具。
