# reo.log

Hugo 製の個人ブログ。テーマは使わず、`layouts/` と `assets/css/` に最小構成を自前で置いている。

## ローカルで書く・確認する

Hugo 0.171.0 (CI と同じ。0.156 以降が必要) が必要。

```bash
hugo server -D
```

- http://localhost:1313 で確認できる。保存すると自動でリロードされる
- `-D` で `draft: true` の下書きも表示する（公開ビルドでは出ない）
- GoatCounter は本番ビルドのみ読み込むので、ローカルのアクセスは計測されない
- OGP 画像の自動生成は CI でだけ動く。ローカルでは既定画像になる（下の「OGP 画像」参照）

### 記事を追加する

```bash
hugo new posts/category/go/2026/12/04/index.md
```

`archetypes/default.md` の雛形（`draft: true`、`author`、`categories`、`tags` 入り）ができる。画像は同じディレクトリに置く。公開するときは `draft: true` を消す。

## 構成

- `layouts/` … テンプレート (トップ / 一覧 / 記事 / タグ / 404 とショートコード `img` `x` `youtube`)
- `assets/css/` … CSS。ライトテーマのみ。`chroma.css` はコードハイライト用 (`hugo gen chromastyles` で生成)
- `assets/js/copy-link.js` … 記事末尾の「リンクをコピー」ボタン用 (自前の JS はこれだけ)
- `data/` … プロフィール・経歴 (トップに表示)

## セキュリティ方針

- 外部の JS は GoatCounter のみ (`hugo.yaml` の `params.goatCounter` を空にすると外れる)
- CSP は `<meta>` で設定 (`layouts/partials/head.html`)。iframe は SpeakerDeck / YouTube(nocookie) のみ許可 (`{{< speakerdeck id="..." title="..." >}}`)。他の埋め込み元を使うときは `frame-src` に追加する
- X の埋め込み (`{{< x user="..." id="..." >}}`) は外部スクリプトを読み込まない。ビルド時に oEmbed (`publish.x.com`) からツイート本文のテキストだけを取得して描画し、取得できなければリンク表示に戻る（ビルドは失敗しない。警告がログに出る）。ビルド時の外部アクセスは `hugo.yaml` の `security.http.urls` でこの 1 つだけ許可している
- 記事内の生 HTML は無効 (`markup.goldmark.renderer.unsafe: false`)。埋め込みは shortcode (`speakerdeck` / `x` / `youtube` / `img`) を使う。インラインスタイルも使わないので CSP は `unsafe-inline` なし
- GitHub Actions は commit SHA で固定し、Hugo 本体は SHA256 を検証してからインストールする。Dependabot (`.github/dependabot.yml`) が月次で Actions の更新 PR を出す

## OGP 画像

- 記事の front matter で `images: [ogp/xxx.png]` を指定するとそれを使う
- 指定がなければ、CI のビルド時に `scripts/gen-ogp.sh` が `tcardgen` で `static/ogp/auto/` に自動生成した画像を使う (コミットしない)
- どちらもなければ `images/bio_1.jpg`
- ローカルで生成したい場合は `tcardgen` と Kinto Sans (`KintoSans-{Bold,Medium,Regular}.ttf`) を用意して `scripts/gen-ogp.sh <fontDir>`

## デプロイ

`source` ブランチへの push で GitHub Actions がビルドし、公式の `actions/deploy-pages` で GitHub Pages に公開する（`main` ブランチは使わない）。PR ではビルドのみでデプロイはしない。

リポジトリの Settings → Pages → Build and deployment → Source を **GitHub Actions** にしておく必要がある。
