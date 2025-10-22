require 'omniauth-oauth2'

# NOTE: Rails6以降はZeitwerk対応のため、ディレクトリを構成を変える必要あり
# 「lib/【omni_auth】/stragies」でなければautoloadできない。また、「module OmniAuth」でなければomniauthが認識しない
module OmniAuth
  module Strategies
    class MyTweetApp < OmniAuth::Strategies::OAuth2
      option :name, 'my_tweet_app'
      option :client_options, { site: ENV['OAUTH_BASE_URL'] }
    end
  end
end
