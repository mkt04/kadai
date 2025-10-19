require 'rails_helper'

RSpec.describe "photographs/new", type: :view do
  before(:each) do
    assign(:photograph, Photograph.new(
      title: "MyString"
    ))
  end

  it "renders new photograph form" do
    render

    assert_select "form[action=?][method=?]", photographs_path, "post" do

      assert_select "input[name=?]", "photograph[title]"
    end
  end
end
