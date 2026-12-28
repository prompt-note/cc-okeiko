# 章の一覧

- 「ID」は進捗の記録と教材のファイル名（`lessons/<ID>.md`）に使う。公開後は変えない
- 「章」は表示と引数に使う。並べ替えで変わることがある
- 全25章（準備1、本編13、発展編11）。教材はすべて揃っている

## 準備

| 章 | ID | 題名 | 主な内容 |
|---|---|---|---|
| 0 | `diagnosis` | 診断 | 今の設定と使い方を見て、力を入れる章を見つける |

## 本編（順番に受ける）

| 章 | ID | 題名 | 主な内容 |
|---|---|---|---|
| 1 | `context` | コンテキストの仕組み | エージェントループ、組み込みツール、キャッシュ |
| 2 | `permissions` | 権限と安全 | 権限ルールとモード、サンドボックスの基本 |
| 3 | `prompting` | 頼み方と検証 | Plan mode、検証手段、`/goal` |
| 4 | `sessions` | 会話の管理 | 再開、分岐、巻き戻し、圧縮 |
| 5 | `memory` | CLAUDE.mdとメモリ | rules、自動メモリ |
| 6 | `settings` | 設定と優先順位 | `settings.json`、環境変数、効かないときの調べ方 |
| 7 | `skills` | Skills | 自作と呼び出しの制御 |
| 8 | `hooks` | Hooks | イベント、停止、自動処理 |
| 9 | `mcp` | MCP | 接続、範囲、認証 |
| 10 | `subagents` | Subagents | 自作、使い分け |
| 11 | `parallel` | 並列作業 | worktree、複数セッション |
| 12 | `automation` | 自動化 | `claude -p`、`/loop`、定期実行 |
| 13 | `plugins` | Plugins（卒業制作） | 7〜10章の作品をまとめて配布 |

## 発展編（好きな順に受ける）

「目標」は修了の条件。実技は作るか設定する、体験は一度使う、理解は仕組みと使いどころを説明できること。契約や環境の都合で試せない機能は、理解で修了にできる。

| 章 | ID | 題名 | 主な内容 | 目標 |
|---|---|---|---|---|
| A | `models-costs` | モデルと費用 | モデル、effort、fast mode、使用量 | 実技 |
| B | `interface` | 画面と操作 | ステータスライン、キー設定、出力スタイル、音声入力 | 実技 |
| C | `local-surfaces` | 手元の使う場所 | Desktop、VS Code、JetBrains、Chrome、computer use | 体験 |
| D | `remote-sharing` | 離れて使う、共有する | クラウド、モバイル、Remote Control、Slack、channels、Artifacts | 体験 |
| E | `review-github` | レビューとGitHub | `/code-review`、`/ship`、PR Steward、Approvals、CI | 体験 |
| F | `security-advanced` | 安全の発展 | サンドボックス詳細、dev container、脆弱性の検査、データの扱い | 実技 |
| G | `parallel-advanced` | 並列の発展 | agent view、agent teams、dynamic workflows | 実技 |
| H | `plugins-advanced` | プラグインの発展 | Mods、evals、マーケットプレイスの運営 | 実技 |
| I | `agent-sdk` | Agent SDK | PythonやTypeScriptからの利用 | 実技 |
| J | `large-scale` | 大規模開発と困ったとき | モノレポ、エラー、不調の切り分け | 実技 |
| K | `organization` | 組織での導入 | 管理設定、クラウド経由、ゲートウェイ、監視、セルフホスト | 理解 |

## 機能マップ

公式ドキュメントの全ページを、上の章に割り当てた一覧（`feature-map.tsv`）。受講者がページごとの状態を記録し、まだ触れていない機能を見つけるために使う。

## 学び終えた基準

- 本編13章をすべて修了している
- 発展編11章を、章ごとの目標まで終えている
- 機能マップに「未確認」が残っていない

ここまで届いたら、「その時点の公式機能の全体を把握した」と言える。
