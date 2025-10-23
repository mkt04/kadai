require 'rails_helper'

RSpec.feature "UserLogin", type: :feature do
  let!(:user) { create(:user) }

  scenario "ユーザーがログインに成功する" do
    # ログインページにアクセス
    visit new_user_session_path

    # フォームに入力
    fill_in "user_email", with: user.email
    fill_in "user_password", with: user.password

    # ログインボタンをクリック
    click_button "ログイン"

    # ログイン成功後の画面を確認
    aggregate_failures "ログイン成功時の確認" do
      expect(page).to have_content("ログインしました")
      expect(page).to have_current_path(root_path)
    end
  end

  scenario "ログインに失敗する" do
    # ログインページにアクセス
    visit new_user_session_path

    # 不正な情報を入力
    fill_in "user_email", with: user.email + "wrong"
    fill_in "user_password", with: user.password + "wrong"

    # ログインボタンをクリック
    click_button "ログイン"

    # エラーメッセージを確認
    aggregate_failures "ログイン失敗時の確認" do
      expect(page).to have_content("メールアドレスまたはパスワードが違います")
      expect(page).to have_current_path(new_user_session_path)
    end
  end
end
