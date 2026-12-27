# 組織での導入

目安は30分。目標は理解。管理者でなくても受けられる。

## 目標

チームで使うときに決めることを挙げ、自分たちに合う方針の案を作れる。

## 公式ドキュメント

- https://code.claude.com/docs/en/admin-setup.md
- https://code.claude.com/docs/en/managed-settings.md
- https://code.claude.com/docs/en/server-managed-settings.md
- https://code.claude.com/docs/en/managed-mcp.md
- https://code.claude.com/docs/en/third-party-integrations.md
- https://code.claude.com/docs/en/gateways.md
- https://code.claude.com/docs/en/monitoring-usage.md
- https://code.claude.com/docs/en/analytics.md
- https://code.claude.com/docs/en/self-hosted-environments.md
- https://code.claude.com/docs/en/zero-data-retention.md
- https://code.claude.com/docs/en/champion-kit.md

実際の組織の設定は変えない。契約や法令に関わる判断は、担当の部署に確かめるよう伝える。

## 概要

導入のときに決めることを、順番に見る。

1. **どこを通して使うか**: Anthropicに直接つなぐか、Amazon Bedrock、Google Cloud、Microsoft Foundryなどを通すか。使える機能や認証が変わる
2. **何を強制するか**: 管理設定は、個人やプロジェクトの設定より強い。権限、使えるMCPサーバーやプラグイン、サンドボックスなどを決められる
3. **どう配るか**: 管理画面から届ける方法と、各PCにファイルを置く方法がある
4. **何を測るか**: 使用量、費用、利用状況。OpenTelemetryという共通の形式で、自社の監視の仕組みにも送れる
5. **どこで動かすか**: ゲートウェイを置くと、鍵、予算、記録を1か所で管理できる。セルフホスト環境では、クラウドの会話を自社の設備で動かせる
6. **データをどう扱うか**: 保存期間、学習への利用、業界の規制

## 実験1: 強制と推奨を分ける

想定する組織を1つ決める。自分の職場でも、架空の会社（開発者20人、顧客情報を扱う）でもよい。次の要望を「管理設定で強制」「プロジェクトで共有」「個人に任せる」に分けてもらう。

- 顧客情報のフォルダを読ませない
- テストの実行方法を統一する
- 使えるMCPサーバーを決める
- 使うテーマや出力スタイル
- 確認を省くモードを禁止する

それぞれ、5章で学んだ優先順位と、6章で学んだ限界を使って理由を話してもらう。

## 実験2: 導入の案を1枚にする

次の項目を埋めて、`organization/plan.md` にする。

- 目的と、最初に試す人数と期間
- 使う経路と、その理由
- 必ず守ることを3つ以内
- 費用の上限と、見る指標
- 困ったときの相談先
- 広げるか、やめるかを決める基準

## 適用

案を、反対する立場から見直す。「開発者が困って抜け道を探しそうな決まりはないか」「守れているかを確かめられるか」を考え、1か所直す。

## おさらいの判定基準

1. 管理設定で強制すべきことと、任せるべきことを、理由とあわせて1つずつ挙げられる
2. ゲートウェイを置く利点と負担を説明できる
3. 導入の効果を、使用量以外の何で確かめるかを答えられる
4. 自分だけでは判断できず、専門の担当者に確かめるべきことを挙げられる
