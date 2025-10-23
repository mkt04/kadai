require 'rails_helper'

RSpec.describe MyTweetAppService, type: :service do
  let(:access_token) { 'dummy_access_token' }
  let(:service) { MyTweetAppService.new(access_token) }
  let(:content) { { text: 'テストツイート', url: 'http://example.com' } }

  describe '#post_tweet' do
    context 'ツイートが成功する場合' do
      it 'trueを返すこと' do
        allow_any_instance_of(Faraday::Connection).to receive(:post)
          .with('/api/tweets')
          .and_return(double(status: 201))

        expect(service.post_tweet(content)).to eq(true)
      end
    end

    context 'ツイートが失敗する場合' do
      it 'falseを返すこと' do
        allow_any_instance_of(Faraday::Connection).to receive(:post)
          .with('/api/tweets')
          .and_return(double(status: 500))

        expect(service.post_tweet(content)).to eq(false)
      end
    end

    context '例外が発生する場合' do
      it 'nilを返すこと' do
        allow_any_instance_of(Faraday::Connection).to receive(:post).and_raise(Faraday::Error.new('エラー'))

        expect(service.post_tweet(content)).to eq(nil)
      end
    end
  end
end
