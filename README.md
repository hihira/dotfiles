# dotfiles

macOS (Darwin) および Linux (Ubuntu) 向けの個人用 dotfiles リポジトリです。`setup.sh` を使ってホームディレクトリ配下にシンボリックリンクを展開します。

## 前提条件

- 必須: `git`, `curl`（`vim-plug` の取得に使用）
- 任意（各設定を利用する場合）:
  - Zsh 環境: `zsh`, `sheldon`, Homebrew（macOS）, `fzf`, `fd`, `bat`, `coreutils`
  - Git: `delta`（pager / diff filter）
  - Vim: `gofmt`（Go ファイル保存時の整形）

## セットアップ

### 新規環境

```bash
curl 'https://github.com/hihira/dotfiles/raw/master/setup.sh' | bash
```

> **Note:** `setup.sh` は SSH URL（`git@github.com:hihira/dotfiles.git`）で `~/git/dotfiles` に clone します。あらかじめ GitHub への SSH 接続設定が必要です。

### clone 済み環境

```bash
cd ~/git/dotfiles
./setup.sh
```

`setup.sh` は `ln -svni` でリンクを作成するため、既存ファイルがある環境では対話的に上書きを確認できる `./setup.sh` での実行を推奨します。

### 初回設定

- Vim を起動し、`:PlugInstall` を実行してプラグインをインストールします。

### 分離セットアップ（Neovim）

> **Policy:** `setup.sh` の肥大化を避けるため、新規ツールや分離環境は `setup.sh` に追加せず、専用スクリプトに分離します。

Neovim は Vim と完全に分離（設定・データ・`swap`/`shada`/`undo`・キャッシュを `~/.local/opt/nvim-isolated/` 配下に隔離）して管理します。

```bash
./setup-nvim-isolated.sh
./bin/nvim-isolated
```

## 主な構成

個別ファイルの追加・移動は変わりやすいため、ここではカテゴリごとの大まかな配置方針を示します。正確な対象は [setup.sh](setup.sh) を参照してください。

### `setup.sh` でリンクされる主なカテゴリ

| カテゴリ | 配置先 | 内容 |
| --- | --- | --- |
| シェル | `~/` | `.zshrc`, `.bashrc_alias_*`, `.inputrc`, `.dir_colors` など |
| Zsh プラグイン管理 | `~/.config/sheldon/` | `sheldon/plugins.toml` |
| Vim | `~/`, `~/.vim/` | `.vimrc`, `.vimrc.bundle`, `.vim/`（`filetype.vim`, `ftplugin/`, `after/ftplugin/` など） |
| Git / SSH | `~/`, `~/.ssh/` | `.gitconfig`, `.ssh/config` |
| 補助スクリプト | `~/bin/` | `bin/` の一部スクリプト |

### 専用セットアップスクリプトで管理するカテゴリ

| カテゴリ | スクリプト | 配置先 | 内容 |
| --- | --- | --- | --- |
| Neovim（分離環境） | [setup-nvim-isolated.sh](setup-nvim-isolated.sh) | `~/.local/opt/nvim-isolated/config/nvim` | `nvim/`（Lua 設定）、起動ラッパーは [bin/nvim-isolated](bin/nvim-isolated) |

### セットアップ対象外

- `.tmux.conf`, `.bashrc`, `.bash_profile*`, `env/`, `git/hooks/`, `bin/` のインストーラースクリプトなどは、環境別または手動利用のためのファイルです。
- `auto_make_ln.sh` は旧セットアップスクリプトです（現行は `setup.sh`）。

## 検証・CI

[.github/workflows/main.yml](.github/workflows/main.yml) で以下を検証しています。

- ShellCheck（`.bashrc`, `.bash_profile`, `.zshrc` は除外）
- Ubuntu および macOS 15（Bash / Zsh）での `setup.sh` 実行
- macOS 15（Zsh）での `sheldon` 読み込み確認
- `vint` による Vim スクリプトの lint

[.github/workflows/nvim.yml](.github/workflows/nvim.yml) では Neovim 関連ファイル変更時などに以下を検証しています。

- Ubuntu および macOS 15 での `setup-nvim-isolated.sh` 実行・冪等性確認
- `bin/nvim-isolated` 経由のヘッドレス起動スモークテスト（隔離パス・filetype・主要オプション）

> **Policy:** ローカル環境を clean に維持するため、`ShellCheck` と `vint` はローカルに導入せず、CI でのみ実施します。

`sheldon/plugins.toml` を変更した場合、Zsh / Sheldon 環境ではローカルで以下を確認できます。

```zsh
sheldon source
```

## ローカル固有設定・運用

- マシン固有の Vim 設定は `~/.vimrc.local` などのローカルファイルで上書きする想定です。
- AI エージェント向けの共通規約は [AGENTS.md](AGENTS.md)、Antigravity 固有の運用ルールは [GEMINI.md](GEMINI.md) を参照してください。
