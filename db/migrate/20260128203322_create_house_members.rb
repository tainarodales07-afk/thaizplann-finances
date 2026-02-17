class CreateHouseMembers < ActiveRecord::Migration[7.0]
  def change
    create_table :house_members do |t|
      t.references :user, null: false, foreign_key: true
      t.references :house, null: false, foreign_key: true
      t.decimal :percentage, precision: 5, scale: 2, default: 100.0

      t.timestamps
    end

    # Garantir que um usuário não seja adicionado duas vezes na mesma casa
    add_index :house_members, [ :user_id, :house_id ], unique: true
  end
end
