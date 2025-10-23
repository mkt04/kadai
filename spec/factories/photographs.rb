FactoryBot.define do
  factory :photograph do
    association :user
    title { "title" }
    after(:build) do |photograph|
      photograph.photograph.attach(
        io: File.open(Rails.root.join('spec', 'fixtures', 'sample.jpg')),
        filename: 'sample.jpg',
        content_type: 'image/jpeg'
      )
    end
  end
end
