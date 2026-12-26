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

### 2. 起動処理を責務ごとに整理する

- `vim.opt.emoji = false`を`lua/core/options.lua`へ移動
- Fcitx5のautocmdを`lua/core/autocmds.lua`へ移動
- `init.lua`にはleader設定、コアモジュール読み込み、lazy.nvim導入、`lazy.setup()`のみを残す

完了時の確認項目:

- 起動時にemoji設定が適用される
- InsertLeaveとCmdlineLeaveでFcitx5が無効化される
- `init.lua`から設定処理の重複がなくなる

### 3. 設定リロード処理を見直す

- `<leader>rr`から`core.reload`を呼び出し、コア設定のみを再読み込み
- プラグイン設定の変更はNeovim再起動時に反映
- `HexToggle`を再登録できるようにし、autocmdの重複を防止

完了時の確認項目:

- `<leader>rr`実行後にエラーや重複autocmdが発生しない
- キーマップとコアオプションが再読み込みされる
- プラグイン設定との責務境界が明確になる

### 4. 重複表現とハードコードを共通化する

- lualineのcwd取得で`vim.uv.cwd()`を一度だけ呼び出す
- Pint設定のパスを`vim.fn.stdpath("config")`から構築
- Treesitter・Conform・Blink・LSPで共有するWeb系filetypeを`lua/core/filetypes.lua`へ集約
- lualineとpyrightのroot候補を`lua/core/project.lua`へ集約
- nvim-lintのfiletypeは固有設定として維持

完了時の確認項目:

- Pint設定をNeovim設定ディレクトリから参照できる
- filetypeごとのフォーマット・補完・構文解析が維持される
- lualineとpyrightのroot検出が維持される

### 5. alphaのヘッダーアートを分離する

- header art、footerのセリフ、ボタン表示、起動時間表示処理を`lua/data/alpha.lua`へ分離
- レイアウト、キーマップ、不透明背景、VeryLazy時のfooter更新は`lua/plugins/alpha.lua`に維持

完了時の確認項目:

- ダッシュボードの表示が変わらない
- header、footer、ボタンを独立して変更できる
- 画像生成手順のREADME記載とファイル配置が一致する

## 残りのステップ

なし。
