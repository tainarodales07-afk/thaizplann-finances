class WeeklyExpensesController < ApplicationController
  before_action :require_login

  def index
    # Garante que o usuário tem budget_config
    @budget_config = current_user.budget_config || current_user.create_budget_config(monthly_income: 0, payment_day: 5)

    @current_week_expenses = current_user.weekly_expenses.current_week.order(spent_at: :desc)
    @expenses_by_category = current_user.weekly_expenses.current_week.group(:category).sum(:amount)

    # Informações da semana
    @week_start = Date.today.beginning_of_week
    @week_end = Date.today.end_of_week
  end

  def new
    @expense = WeeklyExpense.new(spent_at: Date.today)
  end

  def create
    @expense = current_user.weekly_expenses.new(expense_params)

    if @expense.save
      redirect_to weekly_expenses_path, notice: "Gasto adicionado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @expense = current_user.weekly_expenses.find(params[:id])
    @expense.destroy
    redirect_to weekly_expenses_path, notice: "Gasto removido!"
  end

  private

  def expense_params
    params.require(:weekly_expense).permit(:description, :amount, :category, :spent_at)
  end
end