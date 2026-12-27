# Agent SDK

目安は40分。PythonかTypeScriptを使う。

## 目標

Claude Codeの仕組みを自分のプログラムから使い、`claude -p` との使い分けを判断できる。

## 公式ドキュメント

- https://code.claude.com/docs/en/agent-sdk/overview.md
- https://code.claude.com/docs/en/agent-sdk/quickstart.md
- https://code.claude.com/docs/en/agent-sdk/agent-loop.md
- https://code.claude.com/docs/en/agent-sdk/permissions.md
- https://code.claude.com/docs/en/agent-sdk/custom-tools.md
- https://code.claude.com/docs/en/agent-sdk/structured-outputs.md
- https://code.claude.com/docs/en/agent-sdk/cost-tracking.md
- https://code.claude.com/docs/en/agent-sdk/secure-deployment.md

書き方は更新で変わる。コードは記憶で書かず、公式のクイックスタートと、使う言語の説明を読んでから書く。

## 概要

1. **何か**: Claude Codeと同じループ、ツール、コンテキストの管理を、PythonやTypeScriptから使うためのもの
2. **`claude -p` との違い**: 1回頼んで結果を受け取るなら `claude -p` で足りる。途中の出来事に反応する、独自のツールを渡す、許可をプログラムで決める場合にSDKを使う
3. **通常のAPIとの違い**: APIはモデルとのやり取りだけ。ファイル操作やコマンド実行などの道具とループは、自分で用意する。SDKには最初から入っている
4. **権限と費用**: 無人で動くことが多いので、使える道具と上限を必ず決める。認証と課金の方法は、公式で確かめる

## 実験1: 最小のプログラムを動かす

練習フォルダに `agent-sdk/` を作り、公式のクイックスタートに沿って準備する。ライブラリはこのフォルダの中だけに入れ、事前に了承を得る。

1. 必要な言語のバージョンと、認証の方法を確かめる。鍵をコードに書かない
2. 短いメモを読んで要約する、読むだけのプログラムを作る。道具はファイルを読むものだけ、回数に上限を付ける
3. 実行し、途中でどんなメッセージが流れてくるかを見る

## 実験2: 結果を決まった形で受け取る

1. 要約を「題名」「やること」「期限」の決まった形で返すようにする
2. 期限のないメモを渡し、どうなるかを予想してから試す
3. 失敗したときや上限に達したときに、プログラムがどう振る舞うかを確かめる

## 適用

12章で作った自動化を見直し、`claude -p` のままでよいか、SDKにする理由があるかを決める。

## おさらいの判定基準

1. 最小のプログラムが動く（結果で確かめる）
2. `claude -p`、Agent SDK、通常のAPIの使い分けを、例を挙げて説明できる
3. 作ったプログラムで、使える道具と上限をどこで決めているかを示せる
4. 他の人が使うサービスに組み込む前に、確かめることを2つ挙げられる
