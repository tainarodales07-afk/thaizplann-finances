class HousesController < ApplicationController
  before_action :set_house, only: [ :show, :select, :invite ]

  def index
    @houses = current_user.houses

    # Se não tem casa, redireciona para criar
    if @houses.empty?
      redirect_to new_house_path
    end
  end

  def show
    @bills = @house.bills.order(created_at: :desc) rescue []
    @house_members = @house.house_members.includes(:user)
  end

  def new
    @house = House.new
  end

  def create
    @house = House.new(house_params)

    if @house.save
      # Adiciona o criador como membro com 100%
      HouseMember.create!(
        house: @house,
        user: current_user,
        percentage: 100.0
      )

      redirect_to @house, notice: "Casa criada com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def select
    session[:current_house_id] = @house.id
    redirect_to dashboard_path, notice: "Casa selecionada com sucesso."
  end

  def invite
    @invite_url = join_house_url(@house.invite_token)
  end

  def join
    @house = House.find_by(invite_token: params[:token])

    if @house.nil?
      redirect_to root_path, alert: "Link inválido."
      return
    end

    if @house.users.include?(current_user)
      redirect_to @house, notice: "Você já está nesta casa."
      return
    end

    # Ajusta as porcentagens (divide igualmente entre todos)
    new_percentage = 100.0 / (@house.users.count + 1)

    @house.house_members.update_all(percentage: new_percentage)
    @house.house_members.create!(user: current_user, percentage: new_percentage)

    redirect_to @house, notice: "Você entrou na casa com sucesso!"
  end

  private

  def set_house
    @house = current_user.houses.find(params[:id])
  end

  def house_params
    params.require(:house).permit(:name)
  end
end
