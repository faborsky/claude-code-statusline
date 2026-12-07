# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · **🇯🇵 日本語** · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

シンプルだけど情報量の多い **[Claude Code](https://claude.com/claude-code) 用ステータスライン**です。bash スクリプト 1 本だけで、`jq` 以外の依存はありません。モデル、現在のフォルダ、git ブランチ、コンテキストの使用率、サブスクリプションの利用上限の消費状況を 1 行に表示します。

Claude Code を毎日使う人なら、セッションを離れずに、コンテキストと上限があとどれくらい残っているかを使い切る前に確認できます。

作者：[Jindřich Fáborský](https://www.faborsky.com)

## できること

- モデルと推論レベル（`·xhigh`、レベルに応じて色が変わる）、現在のフォルダ（最後の 3 階層に短縮）、git ブランチ。未コミットの変更があると `±` を表示。
- `Context:` コンテキストウィンドウの使用率を 10 段階のバーで表示し、50%・70%・90% で色が変わります。
- `Cache:` 会話のプロンプトキャッシュが切れるまでの残り分数（サブスクリプションでは最後の応答から 1 時間）。切れると次のメッセージでコンテキスト全体が再処理され、上限を大きく消費します。Claude Code 2.1.251 以降が必要。
- `Limits:` Pro/Max プランの 5 時間枠と週間上限の消費率と、それぞれリセットまでの残り時間（`↻2:14`、`↻3d 4h`）。Console の API キーでは非表示。
- 堅牢：`jq` がなくても入力が不正でも落ちません。システムの言語に依存せず、macOS・Linux・Windows（Git Bash）で動きます。

## クイックスタート

スクリプトを保存し、`~/.claude/settings.json` で有効にします：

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

完全なドキュメント（動作要件、Windows、カスタマイズ、コンテキストの計算方法）は英語です：**[README.md](../README.md)**

## ライセンス

MIT · [LICENSE](../LICENSE)

## 作者

[Jindřich Fáborský](https://www.faborsky.com)、プラハ在住のマーケター・講師。マーケターが AI で自分のツールを作れるよう教えています。
