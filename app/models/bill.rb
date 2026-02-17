class Bill < ApplicationRecord
  belongs_to :house
  has_many :bill_splits, dependent: :destroy

  enum :status, { pending: 0, paid: 1 }, default: :pending

  validates :name, presence: true
  validates :total_amount, presence: true, numericality: { greater_than: 0 }
  validates :due_date, presence: true

  # Calcula o valor por pessoa
  def amount_per_person
    return total_amount unless shared?

    members_count = house.house_members.count
    return total_amount if members_count == 0

    total_amount / members_count
  end

  # Calcula o valor para um usuário específico baseado na porcentagem
  def amount_for_user(user)
    house_member = house.house_members.find_by(user: user)
    return 0 unless house_member

    if shared?
      total_amount * (house_member.percentage / 100.0)
    else
      total_amount
    end
  end
end
