class HouseMember < ApplicationRecord
  belongs_to :user
  belongs_to :house

  validates :percentage, presence: true,
                         numericality: { greater_than: 0, less_than_or_equal_to: 100 }
  validates :user_id, uniqueness: { scope: :house_id, message: "já está nesta casa" }
end
