class CreateBudgetConfigs < ActiveRecord::Migration[8.1]
  def change
    create_table :budget_configs do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :monthly_income, precision: 10, scale: 2, default: 0.0
      t.integer :payment_day, default: 5

      t.timestamps
    end
  end
end
