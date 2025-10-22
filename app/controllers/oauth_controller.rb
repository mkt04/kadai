class OauthController < ApplicationController
  def callback
    auth_hash = request.env['omniauth.auth']
    if auth_hash.present?
      session[:my_tweet_app_access_token] = auth_hash['credentials']['token']
      redirect_to root_path, notice: 'MyTweetAppの認証に成功しました'
    else
      redirect_to root_path, alert: 'MyTweetAppの認証に失敗しました'
    end
  end

  def failure
    redirect_to root_path, alert: 'MyTweetAppの認証に失敗しました'
  end
end
