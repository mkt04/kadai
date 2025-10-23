# 環境構築手順
- git cloneでソースを持ってくる
- .env.example をコピーし、.envを作成する
  - .envの中身は、別途共有のパラメータを設定する
- docker compose build
- docker compose run web rails db:create
- docker compose up -d
