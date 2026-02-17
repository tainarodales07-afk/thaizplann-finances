class WishlistsController < ApplicationController
  before_action :require_login
  before_action :set_wishlist, only: [ :edit, :update, :destroy, :purchase ]

  def index
    # Corrige items com purchased nil
    current_user.wishlists.where(purchased: nil).update_all(purchased: false)

    @wishlists = current_user.wishlists.where(purchased: false).order(priority: :desc, created_at: :desc)

    if params[:priority].present? && params[:priority] != "todos"
      @wishlists = @wishlists.where(priority: params[:priority])
    end

    @purchased_items = current_user.wishlists.where(purchased: true).order(purchased_at: :desc)
    @available_budget = calculate_available_budget
  end

  def new
    @wishlist = Wishlist.new
  end

  def create
    @wishlist = current_user.wishlists.new(wishlist_params)

    if @wishlist.save
      redirect_to wishlists_path, notice: "Item adicionado à lista de desejos!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @wishlist.update(wishlist_params)
      redirect_to wishlists_path, notice: "Item atualizado com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @wishlist.destroy
    redirect_to wishlists_path, notice: "Item removido da lista de desejos!"
  end

  def purchase
    @wishlist.mark_as_purchased!
    redirect_to wishlists_path, notice: "🎉 Parabéns pela compra!"
  end

  private

  def set_wishlist
    @wishlist = current_user.wishlists.find(params[:id])
  end

  def wishlist_params
    params.require(:wishlist).permit(:name, :amount, :priority)
  end

  def calculate_available_budget
    1000.00
  end
end
