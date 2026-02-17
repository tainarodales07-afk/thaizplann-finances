class SettingsController < ApplicationController
  before_action :require_login

  def show
    @user = current_user
    @budget_config = current_user.budget_config || current_user.create_budget_config(monthly_income: 0, payment_day: 5)
  end

  def update_profile
    @user = current_user

    if @user.update(user_params)
      redirect_to settings_path, notice: "Perfil atualizado com sucesso!"
    else
      @budget_config = @user.budget_config
      flash.now[:alert] = "Erro ao atualizar perfil: #{@user.errors.full_messages.join(', ')}"
      render :show, status: :unprocessable_entity
    end
  end

  def update_budget
    @budget_config = current_user.budget_config

    if @budget_config.update(budget_params)
      redirect_to settings_path, notice: "Configurações financeiras atualizadas!"
    else
      @user = current_user
      flash.now[:alert] = "Erro ao atualizar: #{@budget_config.errors.full_messages.join(', ')}"
      render :show, status: :unprocessable_entity
    end
  end

  def update_password
    @user = current_user

    unless @user.authenticate(params[:current_password])
      redirect_to settings_path, alert: "Senha atual incorreta."
      return
    end

    if @user.update(password: params[:new_password], password_confirmation: params[:password_confirmation])
      redirect_to settings_path, notice: "Senha alterada com sucesso!"
    else
      redirect_to settings_path, alert: "Erro ao alterar senha: #{@user.errors.full_messages.join(', ')}"
    end
  end

  def destroy_account
    current_user.destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Conta excluída com sucesso."
  end

  private

  def user_params
    params.require(:user).permit(:name, :email)
  end

  def budget_params
    params.require(:budget_config).permit(:monthly_income, :payment_day)
  end
end
