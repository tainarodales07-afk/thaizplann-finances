class CreateGoals < ActiveRecord::Migration[8.1]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.decimal :target_amount, precision: 10, scale: 2, null: false
      t.decimal :current_amount, precision: 10, scale: 2, default: 0.0
      t.date :deadline
      t.integer :priority, default: 1
      t.boolean :completed, default: false

      t.timestamps
    end

    add_index :goals, :priority
    add_index :goals, :completed
  end
end
