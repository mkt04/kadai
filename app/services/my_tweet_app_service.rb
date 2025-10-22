class MyTweetAppService
  API_BASE_URL = 'http://unifa-recruit-my-tweet-app.ap-northeast-1.elasticbeanstalk.com'

  def initialize(access_token)
    @access_token = access_token
    @connection = Faraday.new(url: API_BASE_URL) do |conn|
      conn.headers['Authorization'] = "Bearer #{@access_token}"
      conn.adapter Faraday.default_adapter
      conn.request :url_encoded 
      conn.response :logger
    end
  end

  def post_tweet(content)
    response = @connection.post('/api/tweets') do |req|
      req.headers['Content-Type'] = 'application/json'
      req.body = content.to_json
    end
    
    return response.status == 201
  rescue Faraday::Error => e
    Rails.logger.error("Failed to post tweet: #{e.message}")
    return nil
  end
end
