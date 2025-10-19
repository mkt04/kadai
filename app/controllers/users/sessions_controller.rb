class Users::SessionsController < Devise::SessionsController
  def new
    @user = User.new
    super
  end

  def create
    # modelのバリデーションを利用して、空欄チェックを行う
    @user = User.new(email: params[:user][:email], password: params[:user][:password])
    if @user.invalid?
      render :new, status: :unprocessable_entity, layout: 'application'
      return
    end

    # deviseの認証を実行
    resource = warden.authenticate(auth_options)
    if resource.nil?
      # エラーはバリデーションエラーに格納
      @user.errors.add(:base, I18n.t('devise.failure.invalid', authentication_keys: 'メールアドレス'))

      render :new, status: :unprocessable_entity, layout: 'application'
      return
    end

    set_flash_message!(:notice, :signed_in)
    sign_in(resource_name, resource)
    respond_with resource, location: after_sign_in_path_for(resource)
  end
end