# dotfiles

[@psephopaiktes](https://github.com/psephopaiktes/) のMac初期設定用


## 検討中
- [ ] Snapzyいらんかも
- [ ] 暫定: 
    - sudo defaults write com.apple.CoreBrightness LEBacklightMode -int 0 でオフにした。BTTでオンにできるはず
    - 戻すなら sudo defaults delete com.apple.CoreBrightness LEBacklightMode


<br /><br />

## 旧Macの対応
1. ローカル設定のバックアップ
    - `~/projects`配下のローカルリポジトリ群は変更をPushしておく。DesktopやDownloadフォルダのバックアップ。
    - RaycastでExportコマンドの実施
    - クラウドストレージ同期
    - Logi Option のバックアップ確認
1. Music.app からサインアウト
    - メニューの`Account`からサインアウト
1. Message.app からサインアウト
    - メニューの`Messages`>`Preferences`の`iMessage`タブからサインアウト
1. 常駐アプリを切る
1. iCloud からサインアウト
    - `iCloud`で`Find My`を無効化
    - アカウントメニューの最下部からサインアウト
1. ペアリングした Bluetooth デバイスをすべて削除

### そのまま初期化する場合

[Macを消去して工場出荷時の初期設定にリセットする - Apple サポート (日本)](https://support.apple.com/ja-jp/102664)

※ OSに対応した最新の情報を確認すること


<br /><br />


## 初期設定手順

**適宜再起動推奨**

1. パスワードと指紋を登録

1. Gitを使えるようにするために Command Line Tools をインストール→実際に**Xcodeを起動**して同意
    ```zsh
    xcode-select --install
    ```

1. `mas`で必要になるため、App Storeへサインインしておく

1. 以下のコマンドを実行。途中でGitHub認証やパスワード入力を求められる。miseの実行が止まった場合はパスワード入力する。
    ```zsh
    (
      set -e
      init_script="$(mktemp "${TMPDIR:-/tmp}/dotfiles-init.XXXXXX")"
      trap 'rm -f "$init_script"' EXIT
      curl -fsSL https://raw.githubusercontent.com/psephopaiktes/dotfiles/main/init.sh -o "$init_script"
      zsh "$init_script"
    )
    ```
    `mise bootstrap` により以下が自動実行されます。
    - miseのインストール
    - このリポジトリのCloneとmiseグローバル設定への接続
    - CLI・アプリ・Mac App Storeアプリのインストール
    - dotfilesのシンボリックリンク作成
    - Node.js・Python・各種Agent CLIのインストール
    - Gitリポジトリ、macOS defaults、Agent Skills、MCPの設定

1. [Macのシステム環境設定](./doc/mac-setting.md)を行う

1. [アプリ設定](./doc/app-setting.md)を行う

1. miseで管理していないものをインストール
    - [Material Icon Font](https://fonts.google.com/download?icon.set=Material+Icons) ※自動導入分だけではフォントが足りない


<br /><br />


## パッケージ・アプリの管理

Homebrew CLIやBrewfileは使用せず、mise内蔵の `brew`・`brew-cask` マネージャーで一元管理しています。新しいアプリを追加したい場合は以下の運用で。

- 検索: [Homebrew Formulae](https://formulae.brew.sh/) でFormula・Cask名を調べる
- 追加: [`mise bootstrap packages use --global`](https://mise.jdx.dev/cli/bootstrap/packages/use.html) で設定への追加とインストールを行う
    ```zsh
    mise bootstrap packages use --global brew:<formula>
    mise bootstrap packages use --global brew-cask:<cask>
    ```
    追加先はmiseの `write_targets.packages` 設定により `.bin/.config/mise/conf.d/20-packages.toml` になる。
- 更新: [`mise bootstrap packages upgrade`](https://mise.jdx.dev/cli/bootstrap/packages/upgrade.html) で設定済みのパッケージ・アプリを一括更新する
    ```zsh
    mise bootstrap packages upgrade
    ```
- 管理: インストール・更新ともmiseへ統一し、`brew install`・`brew upgrade` は使用しない

[mise bootstrap](https://mise.jdx.dev/cli/bootstrap.html) でセットアップ全体を更新するときは、mise本体・リポジトリ・パッケージ・ツール・Agent Skillsをまとめて更新する。

```zsh
mise bootstrap --self-update --update --upgrade --skip-dirty
```

[LaunchAgent](https://mise.jdx.dev/bootstrap/launchd.html)が7日間隔で設定済みのパッケージ・アプリを自動更新し、mise本体・ツール・Agent Skillsの更新を確認する。結果は `~/Library/Logs/dotfiles-update-check.log` に記録する。手動で以下を実行した場合は確認だけで、更新は適用されない。

```zsh
mise run --global --skip-tools updates:check
```
