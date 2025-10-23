require 'rails_helper'

RSpec.describe User, type: :model do
  let(:valid_attributes) { { email: "valid@example.com", password: "password" } }

  describe "バリデーション" do
    it "有効なデータの場合はバリデーションが通ること" do
      user = User.new(valid_attributes)
      expect(user).to be_valid
    end

    it "メールアドレスが必須であること" do
      user = User.new(valid_attributes.merge(email: nil))
      expect(user).not_to be_valid
      expect(user.errors[:email]).to include("は必須項目です。")
    end

    it "メールアドレスが一意であること" do
      User.create!(valid_attributes)
      user = User.new(valid_attributes)
      expect(user).not_to be_valid
      expect(user.errors[:email]).to include("はすでに存在します")
    end

    it "パスワードが必須であること" do
      user = User.new(valid_attributes.merge(password: nil))
      expect(user).not_to be_valid
      expect(user.errors[:password]).to include("は必須項目です。")
    end
  end
end
