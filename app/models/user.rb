class User < ApplicationRecord
  has_secure_password

  has_many :house_members, dependent: :destroy
  has_many :houses, through: :house_members
  has_many :expenses, dependent: :destroy
  has_many :goals, dependent: :destroy
  has_many :wishlists, dependent: :destroy
  has_many :weekly_expenses, dependent: :destroy
  has_one :budget_config, dependent: :destroy



  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: :password_digest_changed?

  after_create :create_default_budget_config

  private

  def create_default_budget_config
      create_budget_config(monthly_income: 0, payment_day: 5)
  end
end

