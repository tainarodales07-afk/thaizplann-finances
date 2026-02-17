class AddConstraintsToExpenses < ActiveRecord::Migration[8.1]
  def change
    change_column_null :expenses, :amount, false
    change_column_null :expenses, :spent_on, false
  end
end
