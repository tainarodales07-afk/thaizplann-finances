class DashboardController < ApplicationController
  before_action :require_login

  def index
    @user = current_user
    @budget_config = current_user.budget_config || current_user.create_budget_config(monthly_income: 0, payment_day: 5)

    # ===== MÊS ATUAL =====
    @current_month = Date.today
    @month_start = @current_month.beginning_of_month
    @month_end = @current_month.end_of_month

    # ===== SEMANA ATUAL =====
    @week_start = Date.today.beginning_of_week
    @week_end = Date.today.end_of_week

    # ===== RESUMO FINANCEIRO =====
    @monthly_income = @budget_config.monthly_income

    # Gastos semanais do mês
    @monthly_expenses = current_user.weekly_expenses
                                    .where(spent_at: @month_start..@month_end)
                                    .sum(:amount)

    # Contas da casa do mês
    @house_bills = current_user.houses
                               .joins(:bills)
                               .where(bills: { due_date: @month_start..@month_end })
                               .sum("bills.total_amount")

    # Total de gastos
    @total_expenses = @monthly_expenses + @house_bills

    # Saldo
    @balance = @monthly_income - @total_expenses

    # ===== CONTROLE SEMANAL =====
    @weekly_budget = @budget_config.weekly_budget
    @weekly_spent = @budget_config.current_week_spent
    @weekly_remaining = @budget_config.weekly_remaining
    @weekly_percentage = @budget_config.weekly_percentage

    # ===== METAS =====
    @goals = current_user.goals.where(completed: false).order(priority: :desc).limit(3)
    @goals_completed = current_user.goals.where(completed: true).count
    @goals_total = current_user.goals.count

    # ===== LISTA DE DESEJOS =====
    @wishlists = current_user.wishlists.where(purchased: false).order(priority: :desc).limit(3)
    @wishlists_total = current_user.wishlists.where(purchased: false).count

    # ===== CASA VIRTUAL =====
    @houses = current_user.houses
    @pending_bills = current_user.houses
                                 .joins(:bills)
                                 .where(bills: { status: "pending", due_date: Date.today..(@month_end) })
                                 .select("bills.*")
                                 .distinct
                                 .limit(3)

    # ===== GASTOS RECENTES =====
    @recent_expenses = current_user.weekly_expenses
                                   .order(spent_at: :desc)
                                   .limit(5)

    # ===== INSIGHTS =====
    @savings_percentage = @monthly_income > 0 ? ((@balance / @monthly_income) * 100).round : 0

    # Categoria que mais gasta
    @top_category = current_user.weekly_expenses
                                .where(spent_at: @month_start..@month_end)
                                .group(:category)
                                .sum(:amount)
                                .max_by { |_k, v| v }
  end
end
