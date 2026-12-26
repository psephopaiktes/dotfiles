---
name: figma-polish
description: FigmaのDesignファイルを作成・編集するときに、既存資産の再利用、Auto Layout、命名、一括編集の共通ルールを適用する。デザインからコードへの変換のみを行う作業は対象外。
---

# Figma Polish

人間が読みやすく、再利用・変更しやすいFigmaの構造を維持する。
対象ファイルのルールと既存資産を確認し、編集後に構造と表示を検証する。

## 作業前の確認

- ユーザーの指示、対象ファイルのSpec、既存のComponent・Style・Variable・ページや画面構造などの登録情報を確認すること。
- 対象ファイル自身と有効なすべてのライブラリに登録された`Library Guidelines`を確認すること。
- ルールが競合する場合は、ユーザーの明示的な指示、対象ファイル固有、プラットフォーム固有、全体共通、本SKILLの順に優先すること。
- **必須**のルールはユーザーの明示的な変更指示がない限り守ること。**原則**の例外を適用した場合は、完了時に理由を報告すること。
- 参照できない資産を「存在しない」と判断しないこと。確認できなかった内容は完了時に報告すること。

## 資産と定義

- **原則**として、指定されたライブラリと対象ファイルで運用されているComponent・Style・Variableを再利用すること。同じ用途の定義を重複して作成しないこと。
- 既存のInstanceはComponent Properties・Variants・Overridesで調整し、既存レイヤーを可能な限りそのまま編集すること。
- **必須**として、依頼に含まれない限り以下の変更を行わないこと。
  - InstanceのDetach
  - Main Componentや共通Style・Variableの変更
  - 既存のライブラリ参照の置き換え
  - 編集可能なUIのFlattenや画像化
- Text・Color・Effect StyleやVariableなどの既存定義を使い、直接指定する値を減らすこと。既存の管理方法を独自方式へ置き換えないこと。
- 新しい定義が必要な場合は、繰り返す構造をComponent、文字組みなどの複合属性をStyle、共通の値をVariableにすることを検討すること。共通化は出現回数だけでなく、役割と変更単位で判断すること。
- Variableは同じ役割でまとめて変更すべき値に使い、同じ数値でも意味が異なる値をまとめないこと。既存のCollection・Mode・命名・Semantic Variable・Aliasを維持し、適切なScopeと対象プロパティを設定すること。
- 既存Variableの値を別用途へ流用しないこと。新規作成したComponent・Style・Variableは、完了時に用途と理由を報告すること。

## レイアウト

- **原則**として、新規作成またはレイアウトを変更するすべてのUIコンテナにAuto Layoutを適用すること。画面全体からサイドバー、ツールバー、リスト、各行、カード、ボタンの内部まで、要素の並び・余白・間隔は親のAuto Layoutで管理すること。
- 通常のFrameやGroupを使う例外は、イラストや地図など、子要素の自由配置が必要な部分に限ること。固定サイズの画面や重ね合わせを含むUIでも、通常の並びにはAuto Layoutを維持すること。
- 一般的なコンテンツ領域は幅Fill・高さHugを基本とし、テキストや要素の増減に追従させること。必要のない固定サイズやAuto Layoutの深いネストを避けること。
- 位置・サイズ・間隔などの数値は可能な限り整数にし、小数値を避けること。
- 間隔やサイズは、既存のルールや視覚的な意図を優先したうえで、できるだけ8の倍数を使うこと。
- デバイスの表示領域、アイコン、操作領域など寸法を維持すべき要素は固定サイズを認める。親のHugと子のFillが相互依存する場合は、構造を見直すか最小・最大サイズを設定すること。
- 重ね合わせやフローから独立した要素にはAbsolute配置を使い、親Frameに対するConstraintsを設定すること。スクロール固定には別途PrototypeのFixedまたはStickyを設定し、必要な余白やSafe Areaを確保すること。

### アートボードのサイズ指定
- アートボードの高さはスクロールの有無や用途に応じてHug＋Minimum Heightまたは固定Heightを使い分けること。
- 具体例: `Device Width = 402`、`Device Height = 874` (Variable) のiPhone画面デザインは、用途に応じて次のように構成すること。

| 用途 | 画面幅 | 画面の高さ | 内側のコンテンツ |
| --- | --- | --- | --- |
| 内容全体を見せる画面一覧 | Device Widthで固定 | Hug＋Minimum HeightにDevice Heightを指定 | 幅Fill・高さHug |
| スクロールを検証するPrototype | Device Widthで固定 | Device Heightで固定 | 幅Fill・高さHugとし、スクロールを設定 |

- Status BarをAbsolute配置する場合は上端＋左右のConstraintsを基本とし、スクロール時にも固定する場合はPrototypeのFixedを設定すること。

## 構造と命名

- 画面やフローはSectionで整理し、既存のPage・Sectionの分類と配置規則に従うこと。画面を並べるためだけのAuto Layout Frameは原則として作成しないこと。
- Layer・Component名は簡潔な英語のTitle Caseとし、階層は` / `、状態は` - `で区切ること。最上位の画面Frameには画面や状態を識別できる具体的な名前を付けてよい。
  - 例：`Video / Top - Error`
- Component Setの状態は名前の接尾辞ではなくVariant Propertiesで管理すること。
  - 例：`State=Error`、`Size=Small`
- FigmaのMulti Editに対応するために、
  - 対応するレイヤーと親の名前・階層をそろえること。同じ親に同名レイヤーが複数ある場合は並び順も維持し、Section単位の照合を考慮すること。
  - 画面内部要素では同じ役割のレイヤーに抽象的な同じ名前を使い、画面固有の具体的な内容を含めないこと。既存ComponentのInstance名は独自に変更せず、Variable・Styleは既存の命名規則に従うこと。
    - NG：`Section for User List`
    - OK：`Section`、`Header`、`Content`、`List`、`Item`
- 作業中に作成した不要なレイヤーや仮の要素は完了前に削除すること。

参考：[Figmaのレイヤー照合条件](https://help.figma.com/hc/en-us/articles/21523793229463-Identify-matching-objects)

## Prototype

- 無駄な接続や重複を避けるため、まずComponent側にPrototypeを設定できないか検討すること。タブやドロワーなどのGlobal Navigation内ボタンのリンク先は、可能なら各InstanceではなくMain Component側へ設定すること。
- Main Componentが別ページや外部Library Fileにあり変更できない場合は、Instance側へ設定してよい。
- 汎用性・再利用性を高めるため、SheetやDialogはOverlayを使い、戻るボタンやCloseボタンにはBackやOverlay Closeを使うこと。
- Prototypeのためだけの余計なオブジェクトやレイヤーを勝手に追加しないこと。必要な場合はユーザーへ確認すること。

## 完了前の確認

- **必須**として、作成・変更したUIのレイヤー構造を確認し、対象のFrame・ComponentのAuto Layout設定（`layoutMode`）を子階層まで検証すること。未適用（`NONE`）、Groupによる配置、通常の並びに使われたAbsolute配置は、上記の例外を除き修正して再確認すること。
- 幅、長いテキスト、要素の増減でレイアウトが崩れないこと。
- 必要なMode・Variant・状態で表示が成立すること。
- Component参照とStyle・Variableの紐付けが維持されていること。
- Hug・Fill・固定サイズ・Constraintsが意図どおりであること。
- スクロール、固定配置、既存のPrototype接続が動作すること。
- 不要なローカル定義や作業用レイヤーが残っていないこと。

完了時には、変更した画面・Component、新規作成したComponent・Style・Variableと理由、Auto Layoutの検証結果、例外とした箇所と理由、確認できなかった項目を簡潔に報告すること。
