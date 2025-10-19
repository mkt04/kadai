# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

# 環境構築（覚書）

git cloneでソースを持ってくる
docker compose run web rails new . --force --database=mysql --skip-bundle --skip-test --skip-docker
docker compose build

docker compose run web rails db:create
docker compose up -d
