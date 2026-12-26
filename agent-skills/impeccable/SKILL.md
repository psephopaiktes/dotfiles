---
name: impeccable
description: Impeccableを名指しで使用するよう依頼された場合だけ、UIの設計・批評・改善を行う。
disable-model-invocation: true
---

「Impeccableを使って」などの明示的な依頼、`$impeccable`、`/impeccable` のいずれかがある場合だけ実行する。名前への言及や使い方の質問では実行しない。

`~/.local/share/skill-sources/impeccable-upstream/SKILL.md` を読み、依頼された操作と対象に限って従う。自動実行用のフックは導入しない。

- 本体内の `<skill-base-dir>` と `.agents/skills/impeccable/` は上記の本体ディレクトリを指す。作業ディレクトリは対象プロジェクトのままにする。
- miseで取得したスクリプトには実行権限がないため、各コマンドは `sh ~/.local/share/skill-sources/impeccable-upstream/scripts/impeccable <操作> [引数]` で実行する。
