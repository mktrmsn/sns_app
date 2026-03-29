# XXX App

X（旧Twitter）を参考に作ったSNSアプリです。

## URL

※デプロイ後に追記

## 使用技術

| カテゴリ | 技術 |
|---|---|
| バックエンド | Ruby on Rails 8.1 |
| フロントエンド | Bootstrap 5 |
| 認証 | Devise |
| データベース | SQLite3 |
| 画像アップロード | Active Storage |

## 機能一覧

- ユーザー認証（新規登録・ログイン・ログアウト・プロフィール編集）
- 投稿機能（作成・編集・削除・一覧・詳細）
- 画像投稿
- フォロー機能
- コメント機能
- いいね機能
- DM機能

## 画面イメージ

※スクリーンショットを追記予定

## ER図

※追記予定

## セットアップ手順

​```bash
git clone https://github.com/mktrmsn/sns_app.git
cd sns_app
bundle install
rails db:create db:migrate
rails server
​```