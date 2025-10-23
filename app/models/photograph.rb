class Photograph < ApplicationRecord
  has_one_attached :photograph
  belongs_to :user

  validates :title, presence: true, length: { maximum: 30 }
  validate :_photograph_presence

  private

  def _photograph_presence
    errors.add(:photograph, I18n.t('errors.messages.attach', attribute: I18n.t('activerecord.attributes.photograph.photograph'))) if photograph.blank?
  end
end
