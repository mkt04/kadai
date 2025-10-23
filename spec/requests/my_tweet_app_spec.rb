require 'rails_helper'

RSpec.describe "MyTweetApps", type: :request do
  let(:user) { create(:user) }
  let(:session) { { my_tweet_app_access_token: 'valid_access_token'} }

  before do
    sign_in user
  end

  describe "POST /my_tweet_apps" do
    let(:photograph) { create(:photograph) }
    let(:content) { { text: photograph.title, url: url_for(photograph.photograph) } }

    before do
      allow_any_instance_of(MyTweetAppService).to receive(:post_tweet).and_return(post_tweet_result)
    end

    context "正常なリクエストの場合" do
      let(:post_tweet_result) { true }

      it "ツイートが成功し、リダイレクトされること" do
        post my_tweet_app_path, params: { photograph_id: photograph.id }
        expect(response).to redirect_to(photographs_path)
        follow_redirect!
        expect(response.body).to include('ツイートしました')
      end
    end

    context "ツイートに失敗した場合" do
      let(:post_tweet_result) { false }

      it "ツイート失敗のメッセージが表示されること" do
        post my_tweet_app_path, params: { photograph_id: photograph.id }
        expect(response).to redirect_to(photographs_path)
        follow_redirect!
        expect(response.body).to include('ツイートに失敗しました')
      end
    end

    context "エラーが発生した場合" do
      let(:post_tweet_result) { nil }

      it "エラーメッセージが表示されること" do
        allow_any_instance_of(MyTweetAppService).to receive(:post_tweet).and_raise(StandardError.new("エラー内容"))
        post my_tweet_app_path, params: { photograph_id: photograph.id }
        expect(response).to redirect_to(photographs_path)
        follow_redirect!
        expect(response.body).to include('エラーが発生しました: エラー内容')
      end
    end
  end
end
