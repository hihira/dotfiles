# GEMINI.md

このファイルには Antigravity / Gemini 固有の運用ルールのみを記載する。リポジトリ共通の規約は自動読み込みされる [AGENTS.md](AGENTS.md) に集約し、内容を重複させない。

## カスタマイズの配置ルール

- Codex など他のエージェントでも有効な規約・検証コマンド・コミット規約は [AGENTS.md](AGENTS.md) に書く。
- Antigravity 固有の指示のみこの `GEMINI.md` に追記する。
- `@[label](path)` での `AGENTS.md` 展開は使わない（自動読み込みとの二重化とサイズ上限の浪費を避けるため）。
- 再利用したい複数手順のワークフロー（runbook）が必要になった場合は `.agents/skills/<name>/SKILL.md` を検討する。

## 実行・保護ルール

- `setup.sh` の実行や `~/` 配下の変更を伴うコマンドは、ユーザーの明示的な依頼がない限り実行しない。
- 作業開始時に既存の未コミット変更がある場合（特に `.zshrc`、`.gitconfig`、`.vimrc*` 等）、依頼範囲外の差分は戻したり上書きしたりしない。
- `.zshrc` の `# Added by Antigravity CLI installer` のようなツール自動追記行は、明示的な依頼がない限り削除・変更しない。差分に含まれている場合は報告で一言触れる。
- `vint` や `shellcheck` はローカルにインストールせず、Vim スクリプトやシェルスクリプトを変更した場合は `.github/workflows/main.yml` の CI（`shellcheck` / `vim-lint`。`vim-lint` には Discord 通知ステップあり）で確認すべき事項を完了報告に明記する。

## 応答スタイル

- ユーザーへの説明・報告は簡潔な日本語で行う。
- 変更・未検証項目・注意事項（ローカル固有差分など）を箇条書きで短く伝える。
