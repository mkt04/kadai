class Photograph < ApplicationRecord
  has_one_attached :photograph
  belongs_to :user
end
