require 'rails_helper'

RSpec.describe "Oauth", type: :request do
  # TODO: OmniAuthはRackミドルウェアの処理のため、requestスペックのレイヤーではテストできない
  # 具体的には「get oauth_callback_path」などでcontroller#actionを呼べない。設定を追加し、動作させること
  # →時間が足りないため保留

  # before do
  #   OmniAuth.config.test_mode = true
  #   OmniAuth.config.mock_auth[:provider_name] = OmniAuth::AuthHash.new({
  #     provider: 'my_tweet_app',
  #     uid: '12345',
  #     info: { email: 'test@example.com' }
  #   })

  #   sign_in user
  # end

  # describe "GET /callback" do
  #   let(:auth_hash) {{ 'credentials' => { 'token' => token } }}
  #   let(:token) {'token'}

  #   before do
  #     # 認可サーバーの返り値を模したスタブを用意
  #     allow_any_instance_of(ActionDispatch::Request).to receive(:env).and_return('omniauth.auth' => auth_hash)
  #   end

  #   context "認可サーバーからトークンを得られた場合" do
  #     it "セッションにアクセストークンを格納し、トップページにリダイレクトすること" do
  #       # binding.pry
  #       get oauth_callback_path
  #       # binding.pry
  #       expect(session[:my_tweet_app_access_token]).to eq(token)
  #       expect(response).to redirect_to(root_path)
  #       follow_redirect!
  #       expect(response.body).to include('MyTweetAppの認証に成功しました')
  #     end
  #   end

  #   context "認可サーバーからのコールバックにトークンがない場合" do
  #     let(:token) {''}
  
  #     it "エラーメッセージ付きでトップページにリダイレクトすること" do
  #       get oauth_callback_path
  #       expect(session[:my_tweet_app_access_token]).to be_nil
  #       expect(response).to redirect_to(root_path)
  #       follow_redirect!
  #       expect(response.body).to include('MyTweetAppの認証に失敗しました')
  #     end
  #   end
  # end

  # describe "GET /failure" do
  #   it "エラーメッセージ付きでトップページにリダイレクトすること" do
  #     get oauth_failure_path
  #     expect(response).to redirect_to(root_path)
  #     follow_redirect!
  #     expect(response.body).to include('MyTweetAppの認証に失敗しました')
  #   end
  # end
end
