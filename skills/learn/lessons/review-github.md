# レビューとGitHub

目安は30〜40分。目標は体験。

## 目標

変更を人に見せる前の点検と、プルリクエストでの自動化を、任せる範囲を決めて使える。

## 公式ドキュメント

- https://code.claude.com/docs/en/code-review-local.md
- https://code.claude.com/docs/en/ship-command.md
- https://code.claude.com/docs/en/claude-ship.md
- https://code.claude.com/docs/en/code-review.md
- https://code.claude.com/docs/en/pr-steward.md
- https://code.claude.com/docs/en/approvals.md
- https://code.claude.com/docs/en/ultrareview.md
- https://code.claude.com/docs/en/github-actions.md
- https://code.claude.com/docs/en/gitlab-ci-cd.md

## 概要

1. **`/code-review`**: 手元の変更を、会話を知らない別のClaudeが点検する。`--fix` を付けると修正まで行う
2. **`/ship` と `/steward`**: `/ship` は、コミット、push、プルリクエストの作成、点検、その後の対応までを進める。`/steward` は、すでにあるプルリクエストの対応だけを行う。マージは自分でする
3. **チーム向けの自動化**: Code Reviewは自動で点検し、PR Stewardは失敗したチェックや指摘に対応し、Approvalsは誰の承認が必要かを管理する。組織の設定が必要
4. **CI**: GitHub ActionsやGitLab CIの中でClaudeを動かす。鍵の管理と権限を自分で決める

**考え方**: 上に行くほど手元で完結し、下に行くほど外への影響が大きい。

## 実験1: 手元で点検する

練習フォルダに `review-github/` を作り、新しいGitリポジトリにする。正しく動くコードをコミットした後、誤りを2つ入れた変更を加える（コミットの前に了承を得る）。

1. 別のターミナルで起動し、`/code-review` を実行してもらう
2. 入れた誤りが見つかったか、ほかに何を指摘されたかを見る
3. 指摘が正しいかを、受講者が1つずつ判断する

気づいてほしいこと: 見つからないものも、誤った指摘もある。点検は、テストや人の判断の代わりにはならない。

## 実験2: 外に影響する前に、範囲を読む

`/ship` は実行せずに、公式の説明を読み、次を表にする。

- 自動でコミットやpushされるもの
- 自分に残る判断
- 止め方

実際に試したい場合は、練習用のリモートリポジトリで、受講者が自分で入力する。

## 適用

自分の流れに合わせて、「コミット前」「プルリクエストを出すとき」「出した後」のどこに何を入れるかを決める。1人で使うなら、`/code-review` だけでも十分なことが多い。

## おさらいの判定基準

1. `/code-review` を使い、指摘の正しさを自分で判断した（結果で確かめる）
2. `/code-review`、`/ship`、PR Stewardの違いを、外への影響の大きさで説明できる
3. CIでClaudeを動かすとき、外部の人が書いた文章を読ませる危険を説明できる
