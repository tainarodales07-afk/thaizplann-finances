class GoalsController < ApplicationController
  before_action :require_login
  before_action :set_goal, only: [ :edit, :update, :destroy, :add_amount ]

  def index
    @goals = current_user.goals.order(created_at: :desc)
  end

  def new
    @goal = Goal.new
  end

  def create
    @goal = current_user.goals.new(goal_params)

    if @goal.save
      redirect_to goals_path, notice: "Meta criada com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @goal.update(goal_params)
      redirect_to goals_path, notice: "Meta atualizada com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @goal.destroy
    redirect_to goals_path, notice: "Meta removida com sucesso!"
  end

  def add_amount
    amount = params[:amount].to_f

    if amount > 0
      new_amount = @goal.current_amount + amount

      # Marca como completa se atingiu a meta
      if new_amount >= @goal.target_amount
        @goal.update(current_amount: @goal.target_amount, completed: true)
        redirect_to goals_path, notice: "🎉 Parabéns! Você atingiu sua meta!"
      else
        @goal.update(current_amount: new_amount)
        redirect_to goals_path, notice: "Valor adicionado com sucesso!"
      end
    else
      redirect_to goals_path, alert: "Valor inválido."
    end
  end

  private

  def set_goal
    @goal = current_user.goals.find(params[:id])
  end

  def goal_params
    params.require(:goal).permit(:name, :target_amount, :current_amount, :deadline, :priority)
  end
end
