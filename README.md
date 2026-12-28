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

## インストール

ターミナルで実行します。

```bash
claude plugin install cc-okeiko --marketplace prompt-note/cc-okeiko
```

## 使い方

Claude Codeを起動し、`/cc-okeiko:learn` と入力すると始まります。

| コマンド | 動作 |
|---|---|
| `/cc-okeiko:learn` | 続きから始める |
| `/cc-okeiko:learn 1` | 1章を始める（途中なら続きから） |
| `/cc-okeiko:learn 1 restart` | 1章を最初からやり直す |
| `/cc-okeiko:learn list` | 章の一覧と進捗を見る |
| `/cc-okeiko:learn map` | 公式の機能のうち、どこまで確認したかを見る |

### 途中で終了するとき

いつClaude Codeを閉じても問題ありません。次回は `/cc-okeiko:learn` と入力すると、続きから始められます。ステップの途中で閉じた場合は、そのステップの最初から始まります。

進捗を保存するとき、確認の画面が出ることがあります。許可すると保存されます。「今後は聞かない」を選ぶと、毎回確認されなくなります。

## アップデート

新しい章や修正を取り込みます。ターミナルで実行し、終わったらClaude Codeを起動し直してください。

```bash
claude plugin update cc-okeiko@cc-okeiko
```

自動で更新したい場合は、Claude Codeの中で `/plugin` を開き、**Marketplaces** タブで `cc-okeiko` を選んで、自動更新をオンにします。

アップデートしても、レッスンの進捗は消えません。

## アンインストール

ターミナルで実行します。**レッスンの進捗も消えます。**

```bash
claude plugin uninstall cc-okeiko@cc-okeiko
```

進捗を残したい場合は、`--keep-data` を付けます。

```bash
claude plugin uninstall cc-okeiko@cc-okeiko --keep-data
```

配布元の登録も消す場合は、続けて次を実行します。

```bash
claude plugin marketplace remove cc-okeiko
```

レッスンで作った練習用のファイルや、レッスン中に変えた設定は残ります。

## このプラグインがすること

- 進捗を、Claude Codeのプラグイン用データフォルダに保存します
- 機能マップを使うとき、公式ドキュメントの目次を取得して、新しいページがないかを調べます。進捗や設定が送られることはありません
- 練習用のファイルを作ることがあります。既存の設定を変える前には確認するよう、Claudeに指示しています
- 自動で動くHooksや、外部のMCPサーバーは含みません

## ライセンス

[MIT License](LICENSE)
