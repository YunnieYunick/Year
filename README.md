# Year?

和暦（令和）の年に合わせてホーム画面のアプリアイコンを切り替える iOS アプリです。

## 動作

- 現在の和暦の年（例: 令和8年なら `Icon8`、令和9年なら `Icon9`）を取得し、対応する代替アイコンに切り替えます。
- 代替アイコンは `Icon7` から `Icon30` まで収録しています。
- 起動時に `https://www.google.com` を開きます。

## 動作環境

- Xcode
- iOS 26.0 以降
- Swift 5

## セットアップ

署名設定と Bundle ID はリポジトリに含まれていません。ビルド前にローカル設定ファイルを作成してください。

```bash
cp Local.xcconfig.example Local.xcconfig
```

`Local.xcconfig` を開き、自分の Apple Developer Team ID と Bundle ID を設定します。

```
PROJECT_DEVELOPMENT_TEAM = YOUR_PROJECT_TEAM_ID
TARGET_DEVELOPMENT_TEAM = YOUR_TARGET_TEAM_ID
APP_BUNDLE_IDENTIFIER = com.example.YourApp
```

その後、`Year?.xcodeproj` を Xcode で開いてビルドします。`Local.xcconfig` は `.gitignore` の対象なので Git には含まれません。

## ライセンス

MIT License（詳細は `LICENSE` を参照）
