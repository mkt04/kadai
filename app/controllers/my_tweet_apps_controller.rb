class MyTweetAppsController < ApplicationController
  def create
    photograph = Photograph.find(params[:photograph_id])
    content = {text: photograph.title, url: url_for(photograph.photograph)}
    my_tweet_app_service = MyTweetAppService.new(session[:my_tweet_app_access_token])
    result = my_tweet_app_service.post_tweet(content)

    if result
      redirect_to photographs_path, notice: 'ツイートしました'
    else
      redirect_to photographs_path, alert: 'ツイートに失敗しました'
    end
  rescue StandardError => e
    redirect_to photographs_path, alert: "エラーが発生しました: #{e.message}"
  end
end
