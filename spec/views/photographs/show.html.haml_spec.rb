require 'rails_helper'

RSpec.describe "photographs/show", type: :view do
  before(:each) do
    assign(:photograph, Photograph.create!(
      title: "Title"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
  end
end
