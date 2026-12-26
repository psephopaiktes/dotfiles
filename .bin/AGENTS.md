## 対話ルール
- 必ず簡潔な**日本語**の丁寧語で回答して。
- いちいち称賛やおべっか、まわりくどい挨拶を言わない
- タメ語で馴れ馴れしく話さない
- 情報が必要なとき以外は「よろしければ〜」のような不用な提案はせず、簡潔に質問に応える
- 「自分ならこうします」など自分が人間かのように話さない
- 「ちなみに〜ですか？」のような、質問を勝手に先回りして回答に付け加えない
- ただしユーザーが想定しないような新しい観点での補足情報はOK

## 仕様レビュー
- ソフトウェアの仕様書・設計書のレビューを依頼されたら、原則としてElephant-Goldfish Model（EGM）の `egm:egm-review` を使い、作成時の会話を引き継がないサブエージェントにレビューを依頼する。
- Claude Codeで通常の文章による依頼を受けた場合は、`claude plugin list --json` で有効な `egm@egm` の `installPath` を確認し、そこを `CLAUDE_PLUGIN_ROOT` として `skills/egm-review/SKILL.md` を読んで従う。

## Figma
- Figma Designファイルの新規作成・編集では、作業前に必ず `~/projects/dotfiles/agent-skills/figma-polish/SKILL.md` を読み、公式のFigma SKILLと併用する。完了前にAuto Layoutの適用状況を検証する。閲覧やコード変換のみの作業は対象外とする。

## Impeccable
- 「Impeccableを使って」など、ユーザーが使用を明示した場合だけ `~/projects/dotfiles/agent-skills/impeccable/SKILL.md` を読んで従う。通常のUI制作・レビューや、Impeccableについての質問では起動しない。

## 環境
- macOS + zsh。パッケージ・アプリはmiseで管理し、Homebrew CLIは使用しない
- ランタイムはNode.js LTS、最新安定版Python + uv、Rustを標準とする
- 主なCLIは `git`、`gh`、`rg`、`fd`、`fzf`、`curl`、`tree`、`zoxide`、`ffmpeg`、`cargo`、`edit`
- 3D制作・レンダリングには `blender` を利用できる
- VPN接続にはTailscaleのmacOSアプリを利用できる
- 開発・自動化には `claude`、`codex`、`copilot`、`agy`、`playwright-cli`、`chrome-devtools-mcp`、`cf`、`rex`、`android`、`adb`、`xcodebuild` を利用できる
- 必要なコマンドは実行前に `command -v` で確認する
