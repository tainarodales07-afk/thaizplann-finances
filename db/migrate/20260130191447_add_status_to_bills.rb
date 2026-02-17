class AddStatusToBills < ActiveRecord::Migration[8.1]
  def change
    add_column :bills, :status, :integer, default: 0, null: false
    add_index :bills, :status
  end
end
