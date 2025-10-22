Rails.application.config.middleware.use OmniAuth::Builder do
  OmniAuth.config.allowed_request_methods = [:post, :get]

  custom_callback_path = '/oauth/callback'
  provider :my_tweet_app,
    ENV['OAUTH_CLIENT_ID'],
    ENV['OAUTH_CLIENT_SECRET'],
    client_options: {
      site: ENV['OAUTH_BASE_URL'],
      authorize_url: '/oauth/authorize',
      token_url: '/oauth/token',
      redirect_uri: ENV['OAUTH_REDIRECT_BASE_URL'] + custom_callback_path
    },
    callback_path: custom_callback_path, # omniauthのデフォルトは /auth/:provider/callback。redirect_uriと統一するためにデフォルト値を上書き
    authorize_params: {
      scope: 'write_tweet'
    }
end
