require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe "#flash_css" do
    let(:type) { 'other' }

    context "引数が'notice'の場合" do
      let(:type) { 'notice' }
      it "'text-notice'を返すこと" do
        expect(helper.flash_css(type)).to eq("text-notice")
      end
    end

    context "引数が'alert'の場合" do
      let(:type) { 'alert' }
      it "'text-alert'を返すこと" do
        expect(helper.flash_css(type)).to eq("text-alert")
      end
    end

    context "引数が上記以外の場合" do
      it "空文字を返すこと" do
        expect(helper.flash_css(type)).to eq("")
      end
    end
  end
end
