# Mac App Setting

## Primary
アプリ | 設定項目
--|--
クラウドストレージ | ログイン
Logi Options + | ログイン、デバイスのバックアップを復元
Google IME | 入力補助 -「、。」「・「」」「？！」など意外は全部半角入力に<br>一般→スペースの入力 Width:Half<br>一般-候補選択ショートカット-A--L<br>一般-キ-設定の選択-MSIME<br>辞書とキーマップをインポート、履歴サジェストをオフ
Chrome | ログイン, 会社メールでログイン(プロファイルは`利用しない`), + td1q2w, ローカル拡張機能をビルドして反映. chrome://password-manager/settings で `パスワードの入力時に画面ロックを使用する`をオフ
Figma| [Font Installer](https://www.figma.com/ja-jp/downloads/?fuid=636494703104775006)をセットアップ
Visual Studio Code | GitHubでログイン
Raycast | 設定ファイルをDropboxからImport。カレンダーを呼び出してFull Accessを許可
Better Touch Tool |  Dropboxから設定同期, Launch BTT on startup, ライセンスキーをアップロード<br>Appearance of the preview window:Bg #000 20%, Border 0%, Radius 12px
slack | ログイン*2

## Other
アプリ | 設定項目
--|--
Xcode | いちど起動して初期設定しておく
Creative Cloud | Ps・Aiをインストール､ログイン時に起動をオフ､ファイル同期をオフ
ImageOptim | Optimization Lavel: Insane
LINE | Login, Chats > 送信方法⌘Enter
AppCleaner | Smart DeleteをON
アーカイブユーティリティ | 起動して設定 展開後:アーカイブをゴミ箱に入れる
IINA | Utility > Set IINA as the Default Application...<br>import keyconfig
Forklift | 一般>ターミナルを変更、外観>テーマをDefault, Hide Mini、https://binarynights.com/manual#fileviewer 高いしCyberduckでいいかも,,,
Tunnelblick | DropboxからOPVNをインポート。🔒[会社VPN設定](https://cloud.wiki.unext-info.jp/wiki/spaces/DEVOPS/pages/37160015/VPN#macOS)
amical | `F19`(Keychromeの🎙️)で音声入力. `F19+Space`でハンズフリー。英語が入力される場合は`言語を自動検出`の**下**の選択肢をJapaneseに。(スイッチはオンに戻してもOK)。モデルはWhisper medium
Snapzy | Full Screen: `⌘⇧3`, Area: `⌘⇧4`, Scrolling Capture: `⌘⇧6`, Recording: `⌘⇧5`, OCR: `⌘⇧2`
Shortcut | 自宅のWiFiに接続したらミュート解除
フォント | Dropbox/Appからフォントをインストール

## CLI設定
1. いちどターミナルでClaude実行して初期設定がいりそう
1. Figma MCPとかも入れ直さなきゃダメかな
https://developers.figma.com/docs/figma-mcp-server/remote-server-installation/#claude-code

## Craft.doの設定
- 高度な設定 > `複数のブロックにまたがる、、、`: オン
- Macの`キーボード` → `キーボードショートカット` → `アプリのショートカット`から以下を手動登録。めっちゃめんどいがしゃあなし

メニュー | ショートカット
--- | ---
編集->移動->下に移動 | ⇧⌘↓
編集->移動->上に移動 | ⇧⌘↑
形式->本文 | ⌥⌘0
形式->サブタイトル | ⌥⌘2
形式->見出し | ⌥⌘3
ナビゲーション->共有されたドキュメント | ^⌥⌘H (Hyper)
ナビゲーション->お気に入り | ^⌥⌘H (Hyper)
形式->リスト->リストなし | ^⌥⇧⌘H (Hyper)


## 全て終わってから
- `システム設定` > `一般` > `ログイン項目と機能拡張` を整理
  - `機能拡張`からCore Sync を無効化
- よく使うBluetoothデバイスは繋いどく
