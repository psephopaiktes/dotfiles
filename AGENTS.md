# AI向け作業ルール

- `README.md` と `doc/app-setting.md` は、リポジトリ所有者が読むための人間向けドキュメントです。ユーザーが対象ファイルの編集を明示的に依頼するか、具体的な変更内容を許可した場合だけ編集してください。
- レビュー・整合性確認・実装の依頼は、これらのドキュメント自体の編集許可を含みません。
- 作業中にこれらのドキュメントの修正が必要だと判断した場合は、編集せずに必要な変更内容を示し、事前にユーザーの許可を取ってください。
- AI向けの運用メモは、これらのドキュメントではなく、この `AGENTS.md` に記載してください。
- リポジトリ内のURL・ドメイン・個人用メモ・社内情報は、ファイルを問わずリポジトリ所有者が公開を許容しています。機密情報として削除・置換しません。新規の認証トークン・秘密鍵はこの許容に含みません。

## 実装方針

- 個人用の軽量なdotfilesとして、実際の利用に必要な最小限の実装を優先し、特殊なエッジケースのために複雑化しません。

## Mac初期設定の管理

- `.bin/.config/mise/` をセットアップ定義の正本とし、共通設定は `config.toml`、パッケージ・ツール・リポジトリ・dotfiles・macOS defaults・タスクは `conf.d/*.toml` に分けて管理します。
- 初期化と再適用には `mise bootstrap` を使用します。Homebrew Brewfileや独自のlink/install/defaultsスクリプトは作成しません。
- Homebrew CLIは導入せず、mise内蔵の `brew`・`brew-cask` マネージャーでHomebrew Formula・Caskを管理します。パッケージの追加には `mise bootstrap packages use --global`、更新には `mise bootstrap packages upgrade` を使用します。
- ユーザーから「最新版にして」などセットアップ全体の更新を依頼された場合は、作業ツリーを確認してから `mise bootstrap --self-update --update --upgrade --skip-dirty` を使用します。設定の再適用だけなら `--self-update`・`--upgrade` を省き、確認だけなら `mise bootstrap --dry-run --skip-dirty` を使用します。
- mise・ツール・パッケージ・Agent Skillsの更新確認には `mise run --global --skip-tools updates:check` を使用します。macOSではLaunchAgentが7日間隔でパッケージ・アプリを自動更新し、mise本体・ツール・Agent Skillsは確認だけ行います。
- `.bin/` の既存ファイルはシンボリックリンクへ即時反映されます。新規ファイルは `.bin/.config/mise/conf.d/30-repos-dotfiles.toml` の `[dotfiles]` に追加し、`mise dot apply` で反映します。
- 認証トークン・秘密鍵・ログ・キャッシュ・自動生成ファイル・`node_modules` は `.bin/` の管理対象に含めません。
- miseで宣言できない対話処理だけを `shell/bootstrap.sh` に記載します。
- 構文検査には `mise run check` を使用します。

## LLM共通指示の管理

- このルートの `AGENTS.md` はdotfilesリポジトリ内だけの作業ルールです。Mac全体で使うLLM共通指示とは分けて管理します。
- Mac全体のLLM共通指示は `.bin/AGENTS.md` を唯一の正本とします。内容を変更するときはこのファイルだけを編集してください。
- miseの`[dotfiles]`設定が初期化時に `.bin/AGENTS.md` へのシンボリックリンクを次の場所へ作成します。
  - `~/AGENTS.md`
  - `~/.codex/AGENTS.md`
  - `~/.claude/CLAUDE.md`
  - `~/.copilot/copilot-instructions.md`
- `.bin/.codex/AGENTS.md`、`.bin/.claude/CLAUDE.md`、`.bin/.copilot/copilot-instructions.md` は作成しません。
- LLM固有の設定ファイル、MCP設定、statuslineは引き続き各LLMのディレクトリで個別管理します。
- CLI・ランタイム・アプリなどLLMが利用できる主要ツールを追加・削除・置換したときは、同じ変更で `.bin/AGENTS.md` の環境メモも簡潔に更新してください。
- `.bin/.claude/settings.json` のFigma・Atlassian MCP全ツール許可は意図した設定です。セキュリティ上の問題として扱わず、ユーザーの明示的な依頼なしに制限・変更しません。

## Agent Skillsの管理

- 外部SKILLの配布元は `.bin/.config/mise/config.toml` の `[skills]` を正本とし、取得したSKILL実体はリポジトリへ保存しません。
- 自作SKILLは `agent-skills/<skill-name>/SKILL.md` を正本としてリポジトリで管理します。ディレクトリ名とfrontmatterの `name` を一致させてください。
- Figma Agentと共有するSKILLは単一の `SKILL.md` にまとめます。Figma側には同じファイルを手動登録し、変更時も更新します。
- miseが外部SKILLを取得し、自作SKILLとともに `~/.agents/skills` と `~/.claude/skills` へ個別にシンボリックリンクします。初期化と再適用では `mise skills sync --global --prune` を使用します。
- GitHub認証はmise設定へトークンを保存せず、`github.credential_command` から `gh auth token` を実行して利用します。
- 更新確認には `mise run skills:check`、更新には `mise run skills:update` を使用します。
- グローバルのNode・Python・CLIを実行時点の最新版で解決するため、SKILL用の `mise.lock` は作成しません。
- RexのSkillとAgent Hookは外部SKILL管理の例外とし、取得物をリポジトリへ保存せず、bootstrapの最終フックで `rex skill setup --session-naming --agent claude --agent codex` を実行して生成します。Codex Hookの初回承認は各Macで行います。
- 外部SKILLの常設対象は `[skills]` に個別指定した26件です。`path = "skills/*"` や `mise skills add --all` によるリポジトリ単位の全件導入はしません。
- Impeccableの本体は `~/.local/share/skill-sources/impeccable-upstream` にだけリンクし、両Agentには明示指定専用の自作SKILLを公開します。自動チェック用のフックは導入しません。
- 新しいMacでは既存のbootstrapで外部SKILLと自作SKILLを導入します。自作SKILL追加時は `[skills]` に `path:` の配布元を追加してください。
- 基本11件は Modern Web Guidance、Gemini Frontend Design、Remotion、Motion Design、OpenAI Security、Playwright、Android CLI、Cloudflare、Cloudflare CLI、Chrome DevTools、FFmpeg Skillです。
- 社内SKILLは `cx-figma-find` と `cx-jira-create` の2件を常設します。
- Figmaは公式16件のうち `figma-code-connect`、`figma-generate-diagram`、`figma-use-figjam`、`figma-use-slides` を除く12件を常設します。
- `gemini-frontend-design` は新規Web UIの作成・大幅リデザイン時の視覚設計に使います。ユーザー要件と既存デザインシステムを優先し、技術仕様・互換性・アクセシビリティは `modern-web-guidance` を優先します。SKILL内の美的制約を絶対視しません。
- `motion-design` と `figma-use-motion` はモーション設計の参考として使い、ユーザー要件・既存デザイン・各プラットフォームの公式仕様を優先します。SKILL内の演出ルールを絶対視せず、不要なアニメーションは追加しません。
- `playwright-cli` SKILLが使用するCLI本体は `.bin/.config/mise/conf.d/10-tools.toml` の `npm:@playwright/cli` で管理します。
- `cf-cli` SKILLが使用するCLI本体は `.bin/.config/mise/conf.d/10-tools.toml` の `npm:cf` で管理します。
- Chrome DevToolsのCLI本体はmise、MCP設定は各Agentの設定ファイルと `shell/bootstrap.sh` で管理します。
- Remotion本体はグローバルインストールせず、SKILLが `npx create-video@latest` でプロジェクトを作成する際にプロジェクト依存としてインストールします。

## Figmaの管理

- Figma公式SKILLも共通のSKILL保存先から共有し、Claude Codeから利用できるようにします。
- Codexの `.bin/.codex/config.toml` は初回配置用テンプレートです。ChatGPT/Codexが更新する実ファイル `~/.codex/config.toml` は上書きしません。個人設定の既定値を変えるときは両方を更新します。
- Claude CodeのユーザースコープMCPは `~/.claude.json` に保存されるため、`shell/bootstrap.sh` が `claude mcp add` で登録します。

## Pythonの管理

- Python本体は `.bin/.config/mise/conf.d/10-tools.toml` のmiseで管理し、`python = "latest"` で実行時点の最新安定版を利用します。
- uv本体はmiseの `brew` マネージャーでHomebrew Formulaとして管理し、`UV_PYTHON_PREFERENCE = "only-system"` と `UV_PYTHON_SEARCH_PATH` によりuv独自またはFormula依存のPythonを使用せず、miseが選択したPythonだけを利用します。プロジェクトで別バージョンが必要な場合は、そのプロジェクトのmise設定で宣言します。
- dotfilesの初期設定またはPython・mise設定を扱う作業では、作業開始時にPythonの最新安定版を公式情報で確認し、miseの解決結果と一致することを確認してください。
- プレリリース版や特定バージョンへの固定は、ユーザーから明示的に依頼された場合だけ行ってください。
- miseの `brew` マネージャーがFormulaの依存関係として導入するPythonは許可し、削除や禁止をしません。
