# 大規模開発と困ったとき

目安は30分。

## 目標

大きなリポジトリで必要な所だけを見せ、不調のときに原因を順番に絞り込める。

## 公式ドキュメント

- https://code.claude.com/docs/en/large-codebases.md
- https://code.claude.com/docs/en/troubleshooting.md
- https://code.claude.com/docs/en/errors.md
- https://code.claude.com/docs/en/troubleshoot-install.md
- https://code.claude.com/docs/en/debug-your-config.md
- https://code.claude.com/docs/en/plugins/code-intelligence.md
- https://code.claude.com/docs/en/changelog.md
- https://code.claude.com/docs/en/setup.md
- https://code.claude.com/docs/en/authentication.md

## 概要

1. **大きなリポジトリの困りごと**: 関係のない指示やファイルが、コンテキストを埋める
2. **絞り方**: 作業する部分のフォルダで起動する、CLAUDE.mdを部分ごとに分ける、読まなくてよいものを除く、worktreeに必要な部分だけを出す
3. **コードを理解する道具**: code intelligenceのプラグインを入れると、型の誤りや定義の場所を、文字の検索より正確に調べられる
4. **困ったときの分け方**: 入れる、ログインする段階か。設定が効かないのか。動きが遅い、止まるのか。モデルや通信のエラーか。どれかによって、見る場所が違う
5. **最初の道具**: ターミナルの `claude doctor`、会話の中の `/doctor`、`/status`、`/context`、`/debug`

## 実験1: 起動する場所で、見えるものが変わる

練習フォルダに `large-scale/` を作り、`web/` と `api/` に、それぞれ違う指示の `CLAUDE.md` を置く。一番上にも共通の `CLAUDE.md` を置く。

1. `large-scale/` と `large-scale/api/` のそれぞれで起動し、`/context` を比べてもらう
2. 読み込まれたものと、その理由を答えてもらう

## 実験2: 故障を直す

Claudeが練習フォルダだけに不調を1つ仕込み、受講者が原因を探す。仕込んだ内容は、先に言わない。候補:

- hookの登録先のファイル名が違う
- 権限の広いdenyが、必要なコマンドを止めている
- 2つのCLAUDE.mdの指示が矛盾している

1. 症状だけを伝える
2. どこを見るかを、受講者が決める。詰まったらヒントを1つずつ出す
3. 直した後、原因にたどり着いた順番を振り返る

## 適用

自分用の「困ったときの手順」を5行以内で作る。症状、最初に見るもの、公式のどのページを見るか、直らないときに集める情報を入れる。大きなリポジトリを使っているなら、減らせる読み込みを1つ決める。

更新で動きが変わったと感じたときは、changelogで確かめることも伝える。

## おさらいの判定基準

1. 仕込まれた不調の原因を、根拠を示して説明できる
2. 大きなリポジトリで、起動する場所を変える利点を説明できる
3. 「hookが動かない」と「エラーで返事が来ない」で、最初に見る所がどう違うかを答えられる
