---
name: figma-polish
description: FigmaのDesignファイルを作成・編集するときに、既存資産の再利用、Auto Layout、命名、一括編集の共通ルールを適用する。デザインからコードへの変換のみを行う作業は対象外。
---

# Figma Polish

人間が読みやすく、再利用・変更しやすいFigmaの構造を維持する。
対象ファイルのルールと既存資産を確認し、編集後に構造と表示を検証する。

## Figma Design Guidelines

Figma Designファイルを作成・編集する際は、作業開始前に
Figmaの「Library Guidelines」機能に登録されたルールを確認すること。

### 参照対象

- 編集対象のファイル自体に登録されたGuidelines
- 編集対象のファイルで有効になっているすべてのライブラリのGuidelines

### 取得手順

Figma MCPを使用し、以下の手順で取得すること。

1. `get_libraries` で有効なライブラリを特定する。
2. `list_library_guidelines` で対象ファイル自身および各ライブラリの
   Guidelinesファイルを一覧取得する。
3. `get_library_guidelines` で各Guidelinesファイルの内容を取得する。

### 適用ルール

- 取得したデザインルールに従って作業すること。
- ルールが競合する場合は、より具体的な適用対象を持つルールを優先すること。
  例：対象ファイル固有 > プラットフォーム固有 > 全体共通
- Guidelinesが登録されていない場合は、そのまま作業を続行すること。
- 取得に失敗した場合は、未登録と区別し、その旨をユーザーに報告すること。

## ルールの適用

- **必須**のルールは、ユーザーから明示的な変更指示がない限り守ること。
- **原則**のルールは、合理的な理由がある場合に限り例外を認める。例外を適用した場合は、完了時に理由を報告すること。
- 個別の依頼、対象ファイル固有のルール、本ガイドラインの順に優先すること。
- 編集前に、対象のSpecなどに記載されたルールと、既存のComponent・Style・Variable・画面構造を確認すること。
- 参照できない資産を「存在しない」と判断しないこと。確認できなかった内容は完了時に報告すること。

## 既存資産の再利用と保護

- **原則**として、指定されたライブラリと対象ファイルで運用されているComponent・Style・Variableを再利用すること。
- 同じ用途の定義がある場合、重複するComponent・Style・Variableを新規作成しないこと。
- 既存のInstanceは、Component Properties・Variants・Overridesを使って調整すること。
- **必須**として、依頼に含まれない以下の変更を行わないこと。
  - InstanceのDetach
  - Main Componentや共通Style・Variableの変更
  - 既存のライブラリ参照の置き換え
  - 編集可能なUIのFlattenや画像化
- 既存レイヤーは可能な限りそのまま編集し、不要な作り直しを避けること。

## ローカル定義の削減

- **原則**として、Text Style・Color Style・Effect Style・Variableなどの既存定義を使い、直接指定する値を減らすこと。
- 既存のStyleとVariableの使い分けに従い、独自の管理方法へ置き換えないこと。
- 新しいローカル定義が必要な場合、繰り返し登場する構造はComponent化、文字組みなどの複合属性はStyle化、共通の値はVariable化を検討すること。
- 共通化は出現回数だけで判断せず、役割と今後の変更単位を考慮すること。
- 新規作成したComponent・Style・Variableは、完了時に用途と作成理由を報告すること。

## Variable

- 同じ役割を持ち、まとめて変更すべき値をVariable化すること。
- 数値が同じでも意味が異なる場合は、同じVariableにまとめないこと。
  - 例：余白の`16`とアイコンサイズの`16`は、別の意味として扱う。
- 既存のCollection・Mode・命名規則に従うこと。Semantic VariableやAliasが運用されている場合は、その構造を維持すること。
- Variableには用途に応じたScopeを設定すること。
- Variableは定義するだけでなく、対象のプロパティに紐付けること。
- 既存Variableの値を変更して別の用途に流用しないこと。

## Auto Layout

- **原則**として、UIの構造にはAuto Layoutを適用したFrame、もしくはただのFrameを使い、ただのGroupは避けること。
- 幅・高さは、用途に応じて内包（Hug）または拡大（Fill）を優先すること。
- 一般的なコンテンツ領域は幅Fill・高さHugを基本とし、テキストや要素の増減に追従させること。
- テキスト要素の縦横固定サイズは必要なとき以外避けること。
- 不用なAuto Layoutのネスト構造は避け、できるだけ浅くシンプルにすること。
- デバイスの表示領域、アイコン、操作領域など、寸法を維持する必要がある要素は固定サイズを認める。
- 親のHugと子のFillが相互依存する構造を避け、必要に応じて最小・最大サイズを設定すること。

### Absolute配置とスクロール固定

- 重ね合わせやフローから独立した配置が必要な要素には、Absolute配置（Ignore Auto Layout）を使うこと。
- Absolute配置した要素には、親Frameのサイズ変更に応じたConstraintsを設定すること。
- スクロール時に固定する要素は、Absolute配置とは別に、PrototypeのFixedまたはStickyを設定すること。
- 固定要素とコンテンツが意図せず重ならないよう、必要な余白やSafe Areaを確保すること。

### iPhone画面の例

`Device Width = 402`、`Device Height = 874`とする場合、用途に応じて次のように構成する。

| 用途 | 画面幅 | 画面の高さ | 内側のコンテンツ |
| --- | --- | --- | --- |
| 内容全体を見せる画面一覧 | Device Widthで固定 | Hug＋Minimum HeightにDevice Heightを指定 | 幅Fill・高さHug |
| スクロールを検証するPrototype | Device Widthで固定 | Device Heightで固定 | 幅Fill・高さHugとし、スクロールを設定 |

- Status BarをAbsolute配置する場合、Constraintsは上端＋左右を基本とする。
- Status Barをスクロール時にも固定する場合は、PrototypeのFixedを設定する。

## 命名規則

- Layer名・Component名は、人間の可読性を重視した簡潔な英語のTitle Caseとすること。
- 名前に階層を表す場合は` / `、画面の状態などを表す場合は` - `で区切ること。
  - 例：`Video / Top - Error`
- Component SetのVariantは、名前の接尾辞ではなくVariant Propertiesで管理すること。
  - 例：`State=Error`、`Size=Small`
- 画面内部では、同じ役割のレイヤーに同じ名前を使うこと。画面固有の内容を名前に含めないこと。
  - NG例：`Section for User List`
  - OK例：`Section`、`Header`、`Content`、`List`、`Item`
- 最上位の画面Frameには、画面や状態を識別できる具体的な名前を付けてよい。
- **必須**として、既存Componentを配置して使うとき、InstanceのLayer名を独自の命名へ変更しないこと。
- Variable・Styleは、それぞれの既存の命名規則に従うこと。

### Bulk Editへの対応

- 一括編集したい画面間では、対応するレイヤーの名前・親の名前・階層をそろえること。
- 同じ親の中に同名レイヤーが複数ある場合、対応する要素の並び順も維持すること。
- Section内の要素は同じSection内で照合されるため、一括編集したい画面をまとめる単位を考慮すること。

参考：[Figmaのレイヤー照合条件](https://help.figma.com/hc/en-us/articles/21523793229463-Identify-matching-objects)

## 画面の整理

- 画面やフローの整理にはSectionを使うこと。
- 画面を並べるためだけのAuto Layout Frameは、原則として作成しないこと。
- 既存のPage・Sectionの分類や配置規則に従い、依頼に必要な範囲で整理すること。
- 作業中に作成した不要なレイヤーや仮の要素は、完了前に削除すること。

## Figmaプロトタイプ

- Figmaプロトタイプを作成時、無駄な接続や重複する接続を避けるため、まずはComponent側にPrototypeを設定できないか検討すること
  - 例: タブやドロワーなどのGlobal Navigationの画面遷移は各インスタンス側ではなく、Main Component側でPrototypeを設定する
  - ただし、Componentが別ページや外部のLibrary Fileは設定できないので、インスタンス側にPrototype設定してOK
- SheetやDialogなどのモーダルは、PrototypeのOverlayを使うこと。
- 画面上部のツールバーにある戻るボタン、DialogのCloseボタンなどは、PrototypeのBackやOverlay Closeなどを使うこと。
- 勝手にプロトタイプ用の余計なオブジェクト・レイヤーを追加しないこと。必要な場合は、ユーザーに確認をとること。


## 編集後の確認と報告

変更内容に応じて、以下を確認すること。

- 幅の変更、長いテキスト、要素の増減でレイアウトが崩れないこと。
- 必要なMode・Variant・状態で表示が成立すること。
- Component参照、Style・Variableの紐付けが維持されていること。
- Hug・Fill・固定サイズ・Constraintsが意図どおり設定されていること。
- スクロール・固定配置・既存のPrototype接続が意図どおり動作すること。
- 不要なローカル定義や作業用レイヤーが残っていないこと。

完了時には、以下を簡潔に報告すること。

- 変更した画面・Componentと変更内容
- 新規作成したComponent・Style・Variableと作成理由
- 適用した例外とその理由
- 確認できなかった項目
