# 環境構築手順
- git cloneでソースを持ってくる
- .env.example をコピーし、.envを作成する
  - .envの中身は、別途共有のパラメータを設定する
- docker compose build
- docker compose run web rails db:create
- docker compose up -d
- マイグレーションの実行
  - docker compose exec web bash
  - rails db:migrate

# ユーザーの作成
railsのコンテナに入って、rails console でユーザーデータを作成してください
- docker compose exec web bash
- rails c
- User.create(email: "hoge@example.com", password: "任意のパスワード")

# 注意事項
M1以降のMac（apple chip）での動作は未確認になります。
コンテナが動作しない場合は docker-compose.yml に「platform: linux/amd64」の追加などを検証されてください。
