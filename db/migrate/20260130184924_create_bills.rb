class CreateBills < ActiveRecord::Migration[8.1]
  def change
    create_table :bills do |t|
      t.references :house, null: false, foreign_key: true
      t.string :name, null: false
      t.decimal :total_amount, precision: 10, scale: 2, null: false
      t.date :due_date, null: false
      t.integer :status, default: 0
      t.boolean :shared, default: true

      t.timestamps
    end

    add_index :bills, :status
    add_index :bills, :due_date
  end
end
