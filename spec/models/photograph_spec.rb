require 'rails_helper'

RSpec.describe Photograph, type: :model do
  let(:user) { create(:user) }
  let(:valid_attributes) { { title: "Valid Title", photograph: fixture_file_upload("spec/fixtures/sample.jpg", "image/jpeg"), user: user } }

  describe "バリデーション" do
    it "有効なデータの場合はバリデーションが通ること" do
      photograph = Photograph.new(valid_attributes)
      expect(photograph).to be_valid
    end

    it "タイトルが必須であること" do
      photograph = Photograph.new(valid_attributes.merge(title: nil))
      expect(photograph).not_to be_valid
      expect(photograph.errors[:title]).to include(I18n.t('errors.messages.blank', attribute: I18n.t('activerecord.attributes.photograph.title')))
    end

    it "タイトルが30文字以内であること" do
      photograph = Photograph.new(valid_attributes.merge(title: "a" * 31))
      expect(photograph).not_to be_valid
      expect(photograph.errors[:title]).to include(I18n.t('errors.messages.too_long', attribute: I18n.t('activerecord.attributes.photograph.title'), count: 30))
    end

    it "写真が必須であること" do
      photograph = Photograph.new(valid_attributes.merge(photograph: nil))
      expect(photograph).not_to be_valid
      expect(photograph.errors[:photograph]).to include(I18n.t('errors.messages.attach', attribute: I18n.t('activerecord.attributes.photograph.photograph')))
    end
  end

  describe "アソシエーション" do
    it { should belong_to(:user) }
    it { should have_one_attached(:photograph) }
  end
end
