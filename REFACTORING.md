# Neovim設定リファクタリング計画

## 完了済み

### 1. キーマップモジュールの分割

`lua/core/keymaps.lua` をエントリーポイントとして維持し、責務ごとに分割する。

- `lua/core/keymaps/editing.lua`
  - フォーマット・保存
  - レジスタ操作
  - 行編集・選択・移動
  - nvim-surroundのキーマップ
  - HexToggleコマンド
- `lua/core/keymaps/notify.lua`
  - TextYankPost通知
  - 行数の計算
  - ランダム通知処理
- `lua/core/keymaps/ui.lua`
  - ウィンドウ操作
  - バッファ操作
  - リサイズ
  - Spectre
  - 設定リロード
- `lua/core/keymaps/lsp.lua`
  - LspAttach時のキーマップ
  - 診断ジャンプ
- `lua/core/keymaps/terminal.lua`
  - ターミナルモードのキーマップ
  - Lazygitターミナル

完了時の確認項目:

- キーマップの挙動を変更しない
- モジュールごとの構文エラーがない
- Neovimをヘッドレスモードで起動できる

## 残りのステップ

優先順は以下の通り。

### 2. 起動処理を責務ごとに整理する

`init.lua` のプラグインローダー以外の処理を、既存のコアモジュールへ移動する。

対象:

- `vim.opt.emoji = false`
- Fcitx5をInsertLeave / CmdlineLeave時に無効化するautocmd

移動先:

- emoji設定は `lua/core/options.lua`
- Fcitx5のautocmdは `lua/core/autocmds.lua`
- `init.lua`にはleader設定、コアモジュール読み込み、lazy.nvim導入、`lazy.setup()`のみを残す

完了時の確認項目:

- 起動時にemoji設定が適用される
- InsertLeaveとCmdlineLeaveでFcitx5が無効化される
- `init.lua`から設定処理の重複がなくなる

### 3. 設定リロード処理を見直す

`lua/core/keymaps/ui.lua`の`<leader>rr`を再設計する。

候補:

- コアLuaモジュールだけを確実に再読み込みする専用のリロード関数を用意する
- プラグイン設定は再起動時に適用する方針へ統一する
- `dofile(vim.fn.stdpath("config") .. "/init.lua")`は、`lazy.setup()`の再実行を招くため使用をやめる
- 必要ならLazyの`:Lazy reload`やNeovimプロセスの再起動を案内する

完了時の確認項目:

- `<leader>rr`実行後にエラーや重複autocmdが発生しない
- キーマップとコアオプションが再読み込みされる
- プラグイン設定との責務境界が明確になる

### 4. 重複表現とハードコードを共通化する

設定を調査し、繰り返し使われるパスやファイルタイプを共通モジュールへ移す。

主な対象:

- `lua/plugins/lualine.lua`
  - `vim.uv.cwd()`の重複呼び出しを避ける
- `lua/plugins/conform.lua`
  - `~/.config/nvim/pint.json`を`vim.fn.stdpath("config") .. "/pint.json"`へ変更する
- ファイルタイプ一覧
  - Treesitter
  - Conform
  - nvim-lint
  - Blink補完
  - LSP設定
- プロジェクトルート候補
  - lualineのルートパターン
  - pyrightのルート候補

実装方針:

- 共通モジュールは使用箇所が十分あるものだけに限定する
- 単なる定数の移動だけでなく、責務と更新頻度が近い設定をまとめる
- 環境固有の絶対パスを避ける

完了時の確認項目:

- 設定場所を変更してもPint設定を正しく参照できる
- ファイルタイプごとのフォーマット・Lint・補完・構文解析が維持される
- 重複したルート検出ロジックが必要以上に残らない

### 5. alphaのヘッダーアートを分離する

`lua/plugins/alpha.lua`から長いアスキーアートを別のデータファイルへ移す。

候補:

- `lua/data/alpha.lua`
- `lua/data/dashboard.lua`

分離する内容:

- header art
- footerのセリフ
- ボタン表示
- 起動時間表示用の処理

残す内容:

- alphaのレイアウト構築
- キーバッファローカルマップ
- 不透明な背景ハイライト
- VeryLazy時のfooter更新

完了時の確認項目:

- ダッシュボードの表示が変わらない
- header、footer、ボタンを独立して変更できる
- 画像生成手順のREADME記載とファイル配置が一致する

## 推奨する実施順

1. 起動処理の整理
2. 設定リロード処理の修正
3. 重複表現とハードコードの共通化
4. alphaのヘッダーアート分離

各ステップの完了後は、関連する設定をヘッドレスモードで読み込む確認と、Lua構文チェックを行う。
