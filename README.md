# puffer-fish

Hugo 製の個人ブログ。テーマは使わず、`layouts/` と `assets/css/` に最小構成を自前で置いている。

## ローカル確認

Hugo (CI と同じ 0.140.2 推奨) を入れて:

```bash
hugo server
```

## 構成

- `layouts/` … テンプレート (トップ / 一覧 / 記事 / タグ / 404 とショートコード `img` `x` `youtube`)
- `assets/css/` … CSS。ダークモードは `prefers-color-scheme` のみ (JS なし)。`chroma.css` はコードハイライト用 (`hugo gen chromastyles` で生成)
- `data/` … プロフィール・経歴 (トップに表示)

## セキュリティ方針

- JS は読み込まない (GoatCounter のみ。`hugo.yaml` の `params.goatCounter` を空にすると外れる)
- CSP は `<meta>` で設定 (`layouts/partials/head.html`)。iframe は SpeakerDeck / YouTube(nocookie) / Notion のみ許可。他の埋め込み元を使うときは `frame-src` に追加する
- X の埋め込みは外部スクリプトを避けるためリンク表示のみ
- 記事内の生 HTML は許可している (`markup.goldmark.renderer.unsafe`)。自分の記事だけを書く前提

## OGP 画像

- 記事の front matter で `images: [ogp/xxx.png]` を指定するとそれを使う
- 指定がなければ、CI のビルド時に `scripts/gen-ogp.sh` が `tcardgen` で `static/ogp/auto/` に自動生成した画像を使う (コミットしない)
- どちらもなければ `images/bio_1.jpg`
- ローカルで生成したい場合は `tcardgen` と Kinto Sans (`KintoSans-{Bold,Medium,Regular}.ttf`) を用意して `scripts/gen-ogp.sh <fontDir>`

## デプロイ

`source` ブランチへの push で GitHub Actions がビルドし、`main` に公開する。PR ではビルドのみでデプロイはしない。
