# Material Blog Theme Test

独立した Hugo サイトで [material-blog-theme](https://github.com/ams-www/material-blog-theme) を検証するためのテンプレートです。

## 必要なもの

- Git
- Hugo Extended（テーマ側が要求するバージョン）
- GitHub CLI (`gh`) — リポジトリ作成時のみ

## セットアップ

```sh
chmod +x scripts/*.sh
./scripts/create-repo.sh
```

このスクリプトは `kons10/material-blog-theme-test` を **Public** として作成し、現在のディレクトリを `origin` に push します。GitHub CLI で事前に `gh auth login` してください。

既に GitHub 上にリポジトリを作成済みの場合は、通常の `git remote add origin ...` / `git push` で初回 push してください。

## テーマの検証

```sh
./scripts/test-theme.sh
```

ブランチを指定する場合：

```sh
THEME_BRANCH=feature/head-refactor-20261209 ./scripts/test-theme.sh
```

または：

```sh
./scripts/test-theme.sh feature/head-refactor-20261209
```

スクリプトはテーマを一時ディレクトリに clone し、そこを `themesDir` として Hugo を実行します。テーマ本体を作業ツリーに clone したり、テストサイトのファイルを書き換えたりしません。ビルド成果物も一時ディレクトリに出力し、終了時に削除します。

## テスト内容

- ホームページ
- 記事ページ
- description / canonical / robots
- Open Graph / Twitter Card
- JSON-LD
- RSS などの代替出力形式（テーマ側の設定に依存）

テストサイトのコンテンツは意図的に最小限です。必要に応じて `content/` や `hugo.toml` にケースを追加してください。
