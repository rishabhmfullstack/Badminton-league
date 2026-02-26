class AddUserIdToPlayers < ActiveRecord::Migration[8.1]
  def change
    add_reference :players, :user, null: true, foreign_key: true
  end
end
