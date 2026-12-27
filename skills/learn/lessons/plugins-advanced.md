# プラグインの発展

目安は40分。13章を先に受ける。

## 目標

プラグインの効果を測って改善し、画面や動作そのものを変えるModも作れる。

## 公式ドキュメント

- https://code.claude.com/docs/en/plugins/mods/overview.md
- https://code.claude.com/docs/en/plugins/mods/create.md
- https://code.claude.com/docs/en/plugin-evals.md
- https://code.claude.com/docs/en/plugins/measure.md
- https://code.claude.com/docs/en/plugins/create-marketplace.md
- https://code.claude.com/docs/en/plugins/host-marketplace.md
- https://code.claude.com/docs/en/plugins/dependencies.md

## 概要

1. **Mod**: Claude Codeの中で動くプログラム。会話の横にパネルを出す、コマンドを足す、ツールの実行に割り込むなど、画面や動作を変えられる。`plugin.json` を持つプラグインの一種
2. **hookとの違い**: 設定で書くhookは、外のコマンドを呼ぶ。Modは中で動くので、できることも、信頼が必要な度合いも大きい
3. **evals**: 決まった頼みごとを何度か試し、狙いどおりになった割合を測る。プラグインなしの場合とも比べられる。実行のたびに使用量がかかる
4. **マーケットプレイスの運営**: 複数のプラグインを1つの一覧で配る。安定版と先行版を分けることや、依存関係を決めることもできる

## 実験1: 小さなModを作る

必要なバージョンを公式で確かめる。Modの読み込みを確認できるよう、確認を省くモードは使わない。

1. 練習フォルダ `plugins-advanced/` で起動し、「この会話でツールを使った回数を表示する、小さなModを作って」と頼んでもらう
2. 読み込む前に、コードを一緒に読み、何を見て、何を変えるのかを確かめる
3. 動かした後、止め方と外し方を試す

## 実験2: 効果を測る計画を立てる

13章のプラグインを使い、頼みごとを3つと、それぞれの合否の決め方を考える。

1. 「狙いどおり動くはずの頼みごと」を2つ、「使われないはずの頼みごと」を1つ用意する
2. 合否は、文章の印象ではなく、「このファイルができている」「この言葉が含まれる」のように決める
3. 実際に測る場合は、使用量がかかることを伝え、`claude plugin eval init` から始める

## 適用

13章のプラグインを1か所改善し、`version` を上げ、変更点を書く。直す前と後で、同じ頼みごとの結果を比べる。

## おさらいの判定基準

1. Modを動かし、外すところまで行った（結果で確かめる）
2. 設定のhookで足りるものと、Modが必要なものを1つずつ挙げられる
3. 知らない人のModを入れる前に、確かめることを説明できる
4. 「使われないはずの頼みごと」も試す理由を説明できる
