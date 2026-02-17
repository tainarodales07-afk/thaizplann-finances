class CreateWishlists < ActiveRecord::Migration[8.1]
  def change
    create_table :wishlists do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.integer :priority, default: 1
      t.boolean :purchased, default: false, null: false
      t.datetime :purchased_at

      t.timestamps
    end

    add_index :wishlists, :priority
    add_index :wishlists, :purchased
  end
end
