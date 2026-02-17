class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  before_action :require_login

  before_action :load_houses

  private

  def load_houses
    @houses = current_user.houses if current_user
  end


  # Usuário atual
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  # Controle de acesso global
  def require_login
    return if public_page?

    unless logged_in?
      redirect_to onboarding_path
    end
  end

  # Páginas públicas (não exigem login)
  def public_page?
    controller_name == "onboarding" ||
      (controller_name == "sessions" && action_name.in?(%w[new create])) ||
      (controller_name == "users" && action_name.in?(%w[new create]))
  end
end
