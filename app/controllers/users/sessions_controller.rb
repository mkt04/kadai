class Users::SessionsController < Devise::SessionsController
  def new
    super
  end

  def create
    @login_errors = []
    if params[:user][:email].blank?
      @login_errors.push(I18n.t('errors.messages.blank', attribute: I18n.t('activerecord.attributes.user.email')))
    end
    if params[:user][:password].blank?
      @login_errors.push(I18n.t('errors.messages.blank', attribute: I18n.t('activerecord.attributes.user.password')))
    end

    if @login_errors.present?
      render :new, status: :unprocessable_entity, layout: 'application'
      return
    end

    # deviseの認証を実行
    resource = warden.authenticate(auth_options)
    if resource.nil?
      @login_errors.push(I18n.t('devise.failure.invalid', authentication_keys: I18n.t('activerecord.attributes.user.email')))

      render :new, status: :unprocessable_entity, layout: 'application'
      return
    end

    set_flash_message!(:notice, :signed_in)
    sign_in(resource_name, resource)
    respond_with resource, location: after_sign_in_path_for(resource)
  end
end
