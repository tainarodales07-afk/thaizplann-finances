class FixBillSplitsTable < ActiveRecord::Migration[8.1]
  def change
    # Adiciona bill_id
    add_reference :bill_splits, :bill, null: false, foreign_key: true

    # Adiciona user_id
    add_reference :bill_splits, :user, null: false, foreign_key: true

    # Adiciona amount
    add_column :bill_splits, :amount, :decimal, precision: 10, scale: 2, null: false

    # Adiciona status
    add_column :bill_splits, :status, :integer, default: 0, null: false

    # Adiciona índice único
    add_index :bill_splits, [ :bill_id, :user_id ], unique: true
  end
end
