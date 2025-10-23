class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable,
  # :registerable, :recoverable, :rememberable
  # :validatable # カスタムコントローラーで管理するため、deviseのバリデーションは無効化
  devise :database_authenticatable

  validates :email, presence: { message: 'は必須項目です。' }, uniqueness: true
  validates :password, presence: { message: 'は必須項目です。' }
end
