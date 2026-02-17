class MonthlySummariesController < ApplicationController
  before_action :require_login

  def index
    @budget_config = current_user.budget_config || current_user.create_budget_config(monthly_income: 0, payment_day: 5)

    # Mês atual
    @current_month = params[:month] ? Date.parse(params[:month]) : Date.today
    @month_start = @current_month.beginning_of_month
    @month_end = @current_month.end_of_month

    # Receitas
    @total_income = @budget_config.monthly_income

    # Gastos semanais do mês
    @weekly_expenses_total = current_user.weekly_expenses
                                         .where(spent_at: @month_start..@month_end)
                                         .sum(:amount)

    # Contas da casa do mês
    @house_bills_total = current_user.houses
                                     .joins(:bills)
                                     .where(bills: { due_date: @month_start..@month_end })
                                     .sum("bills.total_amount")

    # Total de gastos
    @total_expenses = @weekly_expenses_total + @house_bills_total

    # Saldo
    @balance = @total_income - @total_expenses

    # Gastos por categoria
    @expenses_by_category = current_user.weekly_expenses
                                        .where(spent_at: @month_start..@month_end)
                                        .group(:category)
                                        .sum(:amount)
                                        .sort_by { |_k, v| -v }

    # Mês anterior para comparação
    @previous_month = @current_month - 1.month
    @previous_month_expenses = current_user.weekly_expenses
                                           .where(spent_at: @previous_month.beginning_of_month..@previous_month.end_of_month)
                                           .sum(:amount)

    # Insights
    @savings_percentage = @total_income > 0 ? ((@balance / @total_income) * 100).round : 0
    @biggest_category = @expenses_by_category.first
  end
end
