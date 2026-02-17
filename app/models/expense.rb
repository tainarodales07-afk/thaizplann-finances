class Expense < ApplicationRecord
  belongs_to :user
  belongs_to :category

  validates :amount, presence: true
  validates :spent_on, presence: true
end
