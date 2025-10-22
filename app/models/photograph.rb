class Photograph < ApplicationRecord
  has_one_attached :photograph
  belongs_to :user

  validates :title, presence: true, length: { maximum: 30 }
  validate :_photograph_presence

  private

  def _photograph_presence
    # カスタムメッセージを設定
    errors.add(:photograph, 'を添付してください') if photograph.blank?
  end
end
