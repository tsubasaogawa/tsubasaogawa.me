# AGENTS.md

このリポジトリは、Whiteout Engineering の GitHub Pages サイトを管理します。サイトのソースは `public/` にあります。

## 構成

- `public/_config.yml`: Jekyll の設定。記事の URL は `/articles/:year/:month/:day/:title/`。
- `public/_posts/`: `YYYY-MM-DD-<slug>.md` 形式の記事。フロントマターに `title` と `description` を記載する。
- `public/articles/index.md`: 記事一覧。`site.posts` から記事を生成する。
- `public/_layouts/`、`public/_includes/`、`public/assets/`: 共通レイアウト、部品、スタイル、画像。
- `public/products/`: プロダクトのページと専用アセット。
- `.github/workflows/jekyll-gh-pages.yml`: `main` への push または手動実行でビルドし、GitHub Pages にデプロイする。

## 変更時の注意

- 既存の記事やページの文体、フロントマター、リンクを尊重する。公開済み記事のファイル名や permalink を変えると URL が変わるため、依頼がない限り維持する。
- サイトの文章やプロフィールを変更するときは、確認できない事実を追加しない。
- `public/_site/` や `.jekyll-cache/` などの生成物は編集しない。変更はソースに加える。
- `public/Gemfile` は `public/_plugins/ruby_compatibility.rb` を読み込む。依存関係やビルド環境を変更するときは、この互換性対応を確認する。

## ローカルでの確認

ローカルの Bundler を使う場合は、`public/` で実行する。

```sh
bundle install
bundle exec jekyll build
bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling
```

Docker Compose を使う場合は、リポジトリのルートで実行する。

```sh
docker compose build jekyll
docker compose run --rm jekyll bundle exec jekyll build
docker compose up jekyll-serve
```

プレビューは `http://localhost:4000` で確認する。Podman Compose と Dev Container の手順は `README.md` を参照する。

サイトの変更後は Jekyll のビルドを実行し、表示に関わる変更は該当ページを確認する。ビルドできない場合は、その理由を報告する。
