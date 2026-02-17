class BillSplit < ApplicationRecord
  belongs_to :bill
  belongs_to :user

  enum :status, { pending: 0, paid: 1 }, default: :pending

  validates :amount, presence: true, numericality: { greater_than: 0 }
end
