require 'rails_helper'

RSpec.describe "Photographs", type: :request do
  let(:user) { create(:user) }
  let(:valid_attributes) { { title: "Sample Photo", photograph: fixture_file_upload("spec/fixtures/sample.jpg", "image/jpeg") } }
  let(:invalid_attributes) { { title: "", photograph: nil } }

  before do
    sign_in user
  end

  describe "GET /index" do
    it "正常にアクセスできること" do
      get photographs_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /new" do
    it "正常にアクセスできること" do
      get new_photograph_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /create" do
    context "paramsの値が正しい場合" do
      it "登録に成功し、写真一覧画面に遷移してメッセージ表示すること" do
        expect {
          post photographs_path, params: { photograph: valid_attributes }
        }.to change(Photograph, :count).by(1)
        expect(response).to redirect_to(photographs_path)
        follow_redirect!
        expect(response.body).to include("写真のアップロードに成功しました")
      end
    end

    context "paramsの値に以上がある場合" do
      it "登録に失敗し、写真一覧画面に遷移してメッセージ表示すること" do
        expect {
          post photographs_path, params: { photograph: invalid_attributes }
        }.not_to change(Photograph, :count)
        expect(response).to have_http_status(:unprocessable_entity)
        expect(response.body).to include("error")
      end
    end
  end
end
