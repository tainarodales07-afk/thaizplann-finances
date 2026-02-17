class ExpensesController < ApplicationController
  before_action :require_login

  def index
    @expenses = current_user
                  .expenses
                  .includes(:category)
                  .order(spent_on: :desc)

    @total_by_category = current_user
      .expenses
      .joins(:category)
      .group("categories.name")
      .sum(:amount)
  end

  def new
    @expense = current_user.expenses.new
  end

  def create
    @expense = current_user.expenses.new(expense_params)

    if @expense.save
      redirect_to expenses_path, notice: "Despesa criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def expense_params
    params.require(:expense).permit(
      :amount,
      :description,
      :spent_on,
      :category_id
    )
  end
end
