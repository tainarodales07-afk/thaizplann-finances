class AddInviteTokenToHouses < ActiveRecord::Migration[8.1]
  def change
    add_column :houses, :invite_token, :string
    add_index :houses, :invite_token, unique: true
  end
end
