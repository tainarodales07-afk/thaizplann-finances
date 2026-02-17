class FixBillsTable < ActiveRecord::Migration[8.1]
  def change
    # Adiciona house_id
    add_reference :bills, :house, null: false, foreign_key: true

    # Adiciona name
    add_column :bills, :name, :string, null: false

    # Adiciona total_amount
    add_column :bills, :total_amount, :decimal, precision: 10, scale: 2, null: false

    # Adiciona due_date
    add_column :bills, :due_date, :date, null: false

    # Adiciona shared
    add_column :bills, :shared, :boolean, default: true

    # Adiciona índices
    add_index :bills, :due_date

    # Atualiza status para ter default
    change_column_default :bills, :status, 0
    change_column_null :bills, :status, false
  end
end
