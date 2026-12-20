# AGENTS.md

個人用 dotfiles リポジトリの共通運用ルール。Codex など `AGENTS.md` に対応する任意のエージェントで有効な規約のみを記載する（特定ツール固有の運用は別ファイルで管理する）。

## リポジトリ概要

- デフォルトブランチ: `master`
- 展開方法: `setup.sh` でホームディレクトリ（`~/`）へシンボリックリンクを作成する
- 対象 OS: macOS (Darwin) および Linux (Ubuntu)

## 構成・CI 参照

- 主な構成とセットアップ対象の対応は [README.md](README.md) および [setup.sh](setup.sh) を参照する。
- **セットアップ分離ポリシー:** `setup.sh` を肥大化させないため、新規ツールや分離環境（例: Neovim）は専用スクリプト（例: `setup-nvim-isolated.sh`）に分離する。
- `setup.sh` が現行の基本セットアップスクリプト（CI 対象）、`auto_make_ln.sh` は旧スクリプト（CI 対象外）。
- CI 定義は `.github/workflows/main.yml`（ShellCheck、Ubuntu/macOS での `setup.sh`、Sheldon、`vint`）および `.github/workflows/nvim.yml`（Ubuntu/macOS での `setup-nvim-isolated.sh` 冪等性確認と `bin/nvim-isolated` ヘッドレス起動スモークテスト）。

## 編集ルール

### スコープと既存設定の保護

- 依頼された範囲のみを変更し、無関係なファイル・既存コメントアウト・作業ツリーの未関連差分は触らない。
- `setup.sh` 内の既存のリポジトリ外参照や `~/.vimrc.local` などのローカル上書き参照は、明示的な依頼がない限り削除・変更しない。
- 新しいリポジトリ外参照や外部コマンド依存を追加する場合は、`filereadable()` / `type <cmd>` / `[ -d ... ]` などの存在チェックを入れる。

### セットアップ・マルチ OS 互換性

- 新規設定ファイルの追加・移動・削除時は、`setup.sh`（または専用セットアップスクリプト）の対象と `.github/workflows/main.yml` の更新要否を確認する。
- `setup.sh` は既存対象のまま維持し、新規ツールの追加時は専用スクリプトへ分離する。
- `setup.sh` / `setup-nvim-isolated.sh` はホームディレクトリ配下へ symlink を張るため、ローカル環境でそのまま実行しない。
- OS 固有のパスやコマンド（`uname` 分岐、`pbcopy`、Homebrew、`coreutils` など）を扱う際は macOS / Linux 差異を意識する。
- `auto_make_ln.sh` はレガシーなため、明示的な依頼がない限り変更しない。

### Vim / Neovim 設定

- **Vim:**
  - 共通の既定値は `.vimrc` の `setglobal`（既定: `shiftwidth=2 tabstop=2 softtabstop=2 expandtab`）で管理する。
  - ファイルタイプ固有の上書きは `setlocal` で記述する。新規追加は `.vim/after/ftplugin/<ft>.vim` を優先する。
  - マルチバイト文字を含む Vim スクリプトには `scriptencoding utf-8` を記載する。
  - `vint` の規約に従う。やむを得ず抑制する場合は `.vimrc` と同様に `vint: -<Rule>` / `vint: +<Rule>` と理由・参照リンクのコメントを付ける。
  - `.vimrc.bundle` はシングルクォートを使用する。
- **Neovim（`nvim/`）:**
  - Vim とは設定・データ・状態ファイル（`swap`/`shada`/`undo`）・キャッシュを完全に分離し、`~/.local/opt/nvim-isolated/` 配下で運用する（`bin/nvim-isolated` 経由で `XDG_*_HOME` を切り替える）。
  - 共通オプションは `nvim/lua/config/options.lua`（`vim.opt`）、ファイルタイプ固有の上書きは `nvim/after/ftplugin/<ft>.lua`（`vim.opt_local`）で管理する。
  - デフォルトと同一の設定は記載せず、差分（override）のみを記述する（`options.lua` は Neovim 既定からの差分、`after/ftplugin/` は `options.lua` 既定からの差分）。
  - 外部コマンド依存の autocmd は `vim.fn.executable('<cmd>') == 1` でガードする。

### シェル設定・スクリプト

- `.sh` スクリプトおよび `setup.sh` は ShellCheck を通過する書き方を意識する（`.bashrc`、`.bash_profile`、`.zshrc` は CI の `shellcheck` 除外対象）。
- シェル設定に外部ツール統合を追加する場合は、未インストール環境でエラーにならないようコマンド存在チェックを付ける。

### 機密情報・ローカル固有設定

- 秘密鍵、トークン、認証情報などの機密情報を絶対に書き込まない。
- `.ssh/config` や `.gitconfig` の `[user]` セクションは、明示的な依頼がない限り変更しない。
- `.zshrc` 末尾などのマシン固有パス・インストーラー自動追記ブロック（例: Rancher Desktop、各種 CLI installer）を不用意に削除・改変したり、新規のローカル固有パスを追加したりしない。

## 検証

- **ポリシー:** ローカル環境を clean に維持するため、`ShellCheck` と `vint` はローカルでは実施せず、CI（`.github/workflows/main.yml`）でのみ実施する。
  - これらのツールをローカル環境へインストールしない。
  - 変更時はそれぞれの規約を意識して編集し、検証結果は CI に委ねる。
- `sheldon/plugins.toml` 変更時（既に Zsh / Sheldon 環境がある場合のみ）:
  ```zsh
  sheldon source
  ```

ローカルで安全に実行できない項目（`setup.sh` 全体実行など）や CI でのみ実施するチェック（`ShellCheck`、`vint`）は、推測で成功扱いにせず完了報告で未検証／CI 確認対象と明記する。

## Git / コミット規約

- コミットメッセージは既存の履歴に合わせて英語の Conventional Commits 形式を使う。
  - 例: `feat(vim): ...`, `fix(vim): ...`, `refactor(vim): ...`, `ci(github-actions): ...`, `feat(ci): ...`
  - よく使われる scope: `vim`, `ci`, `setup`, `prompt`, `github-actions`
- `setup.sh` がシンボリックリンク対象にしないルート直下ファイル（例: `README.md`, `AGENTS.md`）の変更時に不要なリンク処理を追加しない。
