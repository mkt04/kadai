class AddUserRefToPhotograph < ActiveRecord::Migration[7.2]
  def change
    add_reference :photographs, :user, null: false, foreign_key: true
  end
end
