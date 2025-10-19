require 'rails_helper'

RSpec.describe "photographs/index", type: :view do
  before(:each) do
    assign(:photographs, [
      Photograph.create!(
        title: "Title"
      ),
      Photograph.create!(
        title: "Title"
      )
    ])
  end

  it "renders a list of photographs" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
  end
end
