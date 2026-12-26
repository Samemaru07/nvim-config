# Neovim Config — ヒロインたちが彩る開発環境

🇯🇵 日本語 | 🇺🇸 [English](/README.en.md)

![header](./.github/assets/header.png)

## 特徴

- **カラースキーム**: [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim)
- **プラグイン管理**: [lazy.nvim](https://github.com/folke/lazy.nvim) と [Mason](https://github.com/williamboman/mason.nvim) によるプラグイン・LSP・フォーマッタの自動セットアップ
- **言語サポート**: Lua、Python、C、Web系、Bash、LaTeX、PHP、SQL、QML（LSP・自動整形対応）
- **執筆・研究環境**: [VimTeX](https://github.com/lervag/vimtex)・[Molten](https://github.com/benlubas/molten-nvim)
- **自作スニペット**: LaTeX・BibTeX向け
- **検索・移動**: [Telescope](https://github.com/nvim-telescope/telescope.nvim)・[Flash](https://github.com/folke/flash.nvim)
- **キャラクター演出**: ダッシュボードでの出迎え、編集操作ごとの通知メッセージ

## 前提条件

- **OS**: Arch Linux（WSLにも対応）
- **パッケージマネージャ**: `pacman`

## ディレクトリ構成

```text
nvim/
    ├ init.lua              # エントリーポイント
    ├ lazy-lock.json        # プラグインのロックファイル
    ├ formatters/           # 各言語用の共通フォーマッタ設定
    ├ lua/
    │   ├ core/             # オプション・キーマップ・オートコマンド
    │   ├ plugins/          # プラグイン設定 (lazy.nvim)
    │   ├ data/             # 通知メッセージ・ダッシュボードデータ
    │   └ snippets/         # 自作スニペット
    └ .github/
        └ assets/           # README用画像
```

## インストール

### 1. 事前準備とクローン

```bash
sudo pacman -S --needed git curl unzip sudo
git clone https://github.com/Samemaru07/nvim-config ~/.config/nvim
```

### 2. 依存パッケージの導入

Neovim・Treesitter・LaTeX・Jupyterに必要なパッケージや補助ファイルを一括導入します（WSL環境では `win32yank.exe` も展開されます）。

```bash
~/.config/nvim/install.sh
```

### 3. 初回起動

```bash
nvim
```

## 主要なキーマップ

- `<leader>` と `<localleader>` はどちらもスペースキーに設定しています。
- レジスタ (`"`) はシステムのクリップボードと共有されます。

| キー               | モード     | 動作                                                       |
| :----------------- | :--------- | :--------------------------------------------------------- |
| `<C-s>`            | n, i, v    | フォーマット & 保存                                        |
| `<leader>sq`       | n, v       | フォーマット & 保存 & バッファ削除                         |
| `<C-g>`            | i, v, c, t | Escキー（ターミナルではノーマルモードへ移行）              |
| `dd` / `c`         | n, v       | ブラックホールレジスタへ削除・変更（クリップボードを維持） |
| `xx` / `<leader>x` | n          | 行をクリップボードへカット                                 |
| `p`                | v          | レジスタを上書きせずに貼り付け                             |
| `s`                | n, v, o    | Flashによるラベルジャンプ                                  |
| `<C-\>`            | i, n, t    | ターミナルのトグル                                         |
| `<leader>ff`       | n          | ファイル検索（Telescope）                                  |
| `<leader>fg`       | n          | 全文検索 / grep（Telescope）                               |
| `<leader>o`        | n          | Oil起動（フローティング）                                  |
| `<leader>g`        | n          | LazyGit起動                                                |
| `<localleader>ll`  | n          | LaTeXコンパイル開始 / 停止（VimTeX）                       |
| `<localleader>mc`  | n          | Notebookの現在セルを実行（Molten）                         |

## こだわりポイント

### ダッシュボード

Neovimを起動するたびに、「ひぐらしのなく頃に」より、**園崎 魅音**ちゃんのアスキーアートとセリフが出迎えてくれます。

![dashboard](./.github/assets/dashboard.png)

> 私の初恋の娘です。
> ぜひお嫁さんになっていただきたい。

<details>
<summary>点字アスキーアートの作り方</summary>

[Braille ASCII Art Generator](https://lazesoftware.com/ja/tool/brailleaagen/) で作成しました。

1. 点字AAにしたい画像を用意
    - ほっぺの赤らみは認識されづらいため、濃い灰色で塗り、つやを白で塗っておきます。
    - 細かい影はAAでは不自然に目立つため、髪の色などは均一にしておきます。
    - 背景がそのままAAになると魅音ちゃんが埋もれるため、背景は白で塗り潰しておきます。
2. サイトにアクセスして `画像から` を選択し、`拡大縮小` を30%ほどに設定します。
    - `詳細設定` を開いて `ネガポジ反転する` にチェックを入れ、`実行` ボタンを押します。
    - フォントサイズを実際の環境に合わせ、黒背景にすると見やすくなります（結果のテキストブロックの大きさも調整可能です）。
3. `クリップボードにコピー` ボタンを押して、`lua/data/alpha.lua` の `header_art` に代入します。
    - セリフが見えるように、上下を多少カットするのがベストです。

![dashboard-making](./.github/assets/dashboard-making-figure.png)

> 魅音ちゃんの画像は[コチラ](https://x.com/5sVzDwTrW9kzYjs/status/1810690455992205717)から引用しました。

</details>

### 通知メッセージ

コピー・ペースト・カット・デリートの操作に応じて、アニメキャラクターたちからランダムに通知が届きます。
メッセージは `lua/data/messages.lua` から自由に変更できます。

![nvim-notify](./.github/assets/nvim-notify.png)

_※ 旧UIで撮影したイメージです。_

特にお気に入りは、

| 操作     | キャラクター            | メッセージ                                                                                                                 |
| -------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| コピー   | 真矢 (蒼穹のファフナー) | おてつだい！<br>3行分のコピー、私も手伝ったよ。...一緒にやると、ちょっと楽しいね。                                         |
| ペースト | 吹雪 (艦これ)           | おまたせしましたっ！<br>3行貼りつけました！えへへ、...上手くいったかな？吹雪、もうちょっと自信ついちゃいそうです！         |
| カット   | パワ子 (チェンソーマン) | さあ、続けなさい<br>3行をブチっと切ったのじゃ！はーっはっはっ！我が手にかかれば何でも消えるのじゃ！...で、これどうすんの？ |
| デリート | タチコマ (攻殻S.A.C.)   | 切り取りましたー！<br>3行を切り取りました！ いったんこっちに持ってきておきますね。……あれ？ これ、どこに運ぶんでしたっけ？  |

> 尊い。尊すぎるよ。

### Hyperとの連携

Markdown編集中に `:MarkdownPreview` を実行すると、ローカルサーバのURLがクリップボードにコピーされます（タチコマからも報告が届きます。えっへん！）。
自作の [Webview機能内蔵Hyper](https://github.com/Samemaru07/hyper-webview-fork/tree/main) と組み合わせれば、分割したペイン上でそのままプレビューのリアルタイム同期が可能です。

![hyper-webview](./.github/assets/hyper-webview.png)

## ライセンス

[MIT License](./LICENSE)
