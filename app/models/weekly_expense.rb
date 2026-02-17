class WeeklyExpense < ApplicationRecord
  belongs_to :user

  CATEGORIES = [
    "Alimentação",
    "Transporte",
    "Lazer",
    "Saúde",
    "Educação",
    "Outros"
  ].freeze

  validates :description, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true, inclusion: { in: CATEGORIES }
  validates :spent_at, presence: true

  # Retorna o emoji da categoria
  def category_emoji
    case category
    when "Alimentação"
      "🍔"
    when "Transporte"
      "🚗"
    when "Lazer"
      "🎮"
    when "Saúde"
      "💊"
    when "Educação"
      "📚"
    else
      "💰"
    end
  end

  # Scope para semana atual
  scope :current_week, -> {
    where(spent_at: Date.today.beginning_of_week..Date.today.end_of_week)
  }

  # Scope por mês
  scope :current_month, -> {
    where(spent_at: Date.today.beginning_of_month..Date.today.end_of_month)
  }
end
