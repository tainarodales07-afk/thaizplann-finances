class BudgetConfig < ApplicationRecord
  belongs_to :user

  validates :monthly_income, numericality: { greater_than_or_equal_to: 0 }
  validates :payment_day, numericality: {
    greater_than_or_equal_to: 1,
    less_than_or_equal_to: 31
  }

  # Calcula orçamento semanal
  def weekly_budget
    return 0 if monthly_income.zero?

    # Pega contas da casa do mês atual
    house_bills = user.houses.joins(:bills)
                      .where(bills: { due_date: Date.today.beginning_of_month..Date.today.end_of_month })
                      .sum("bills.total_amount")

    # Pega reserva para metas (10% da renda por padrão)
    goals_reserve = monthly_income * 0.1

    # Calcula sobra
    remaining = monthly_income - house_bills - goals_reserve

    # Divide por 4 semanas
    remaining / 4.0
  end

  # Calcula gastos da semana atual
  def current_week_spent
    user.weekly_expenses.current_week.sum(:amount)
  end

  # Calcula quanto resta na semana
  def weekly_remaining
    weekly_budget - current_week_spent
  end

  # Percentual gasto da semana
  def weekly_percentage
    return 0 if weekly_budget.zero?
    ((current_week_spent / weekly_budget) * 100).round
  end
end
