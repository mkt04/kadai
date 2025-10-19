require 'rails_helper'

RSpec.describe "photographs/edit", type: :view do
  let(:photograph) {
    Photograph.create!(
      title: "MyString"
    )
  }

  before(:each) do
    assign(:photograph, photograph)
  end

  it "renders the edit photograph form" do
    render

    assert_select "form[action=?][method=?]", photograph_path(photograph), "post" do

      assert_select "input[name=?]", "photograph[title]"
    end
  end
end
