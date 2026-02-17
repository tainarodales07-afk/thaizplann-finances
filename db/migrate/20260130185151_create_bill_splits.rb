class CreateBillSplits < ActiveRecord::Migration[8.1]
  def change
    create_table :bill_splits do |t|
      t.references :bill, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.integer :status, default: 0

      t.timestamps
    end

    add_index :bill_splits, [ :bill_id, :user_id ], unique: true
  end
end
