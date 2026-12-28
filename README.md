# cc-okeiko

Claude Codeを、手を動かしながら1章ずつ学べるお稽古プラグインです。

> [!NOTE]
> 個人が作っている非公式のプラグインです。Anthropicとは関係ありません。
>
> 現在は試用版（0.x.x）です。内容は予告なく変わることがあります。分かりにくい所や誤りを見つけたら、[Issues](https://github.com/prompt-note/cc-okeiko/issues)で、章の番号と気になった文を教えてください。

## 必要なもの

- Claude Code v2.1.292以降
- `git`

Claude Codeのバージョンは `claude --version` で確認できます。古い場合は `claude update` で更新してください。

レッスン中の使用量は、利用者のプランやAPIの使用量に含まれます。

## 使い方

ターミナルで次のコマンドを実行して、インストールします。

```bash
claude plugin install cc-okeiko --marketplace prompt-note/cc-okeiko
```

インストールしたら、Claude Codeの中で次のコマンドを使います。

| コマンド | 動作 |
|---|---|
| `/cc-okeiko:learn` | 続きから始める |
| `/cc-okeiko:learn 1` | 1章を始める（途中なら続きから） |
| `/cc-okeiko:learn 1 restart` | 1章を最初からやり直す |
| `/cc-okeiko:learn list` | 章の一覧と進捗を見る |
| `/cc-okeiko:learn map` | 公式の機能のうち、どこまで確認したかを見る |

## 更新

新しい章や修正は、次のコマンドで取り込めます。更新したら、Claude Codeを起動し直してください。

```bash
claude plugin update cc-okeiko@cc-okeiko
```

自動で更新したい場合は、Claude Codeの中で `/plugin` を開き、**Marketplaces** タブで `cc-okeiko` を選んで、自動更新をオンにします。

更新しても、レッスンの進捗は消えません。

## このプラグインがすること

- 進捗を、Claude Codeのプラグイン用データフォルダに保存します。アンインストールすると、通常は進捗も消えます
- 機能マップを使うとき、公式ドキュメントの目次を取得して、新しいページがないかを調べます。進捗や設定が送られることはありません
- 練習用のファイルを作ることがあります。既存の設定を変える前には確認するよう、Claudeに指示しています
- 自動で動くHooksや、外部のMCPサーバーは含みません

## ライセンス

[MIT License](LICENSE)
