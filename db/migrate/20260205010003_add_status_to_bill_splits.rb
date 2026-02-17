class AddStatusToBillSplits < ActiveRecord::Migration[8.1]
  def change
    add_column :bill_splits, :status, :integer, default: 0, null: false
    add_index :bill_splits, :status
  end
end
