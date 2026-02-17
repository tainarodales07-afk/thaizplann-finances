class CreateWeeklyExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :weekly_expenses do |t|
      t.references :user, null: false, foreign_key: true
      t.string :description, null: false
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.string :category
      t.date :spent_at, null: false

      t.timestamps
    end

    add_index :weekly_expenses, :spent_at
    add_index :weekly_expenses, :category
  end
end
