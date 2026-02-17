class BillsController < ApplicationController
  before_action :set_house
  before_action :set_bill, only: [ :update, :destroy ]

  def create
    @bill = @house.bills.new(bill_params)

    # Se tentou dividir mas está sozinho, força individual
    if @bill.shared? && @house.house_members.count == 1
      @bill.shared = false
    end

    if @bill.save
      redirect_to @house, notice: "Conta adicionada com sucesso!"
    else
      redirect_to @house, alert: "Erro ao adicionar conta: #{@bill.errors.full_messages.join(', ')}"
    end
  end

  def update
    if @bill.update(bill_params)
      redirect_to @house, notice: "Conta atualizada com sucesso!"
    else
      redirect_to @house, alert: "Erro ao atualizar conta."
    end
  end

  def destroy
    @bill.destroy
    redirect_to @house, notice: "Conta removida com sucesso!"
  end

  private

  def set_house
    @house = current_user.houses.find(params[:house_id])
  end

  def set_bill
    @bill = @house.bills.find(params[:id])
  end

  def bill_params
    params.require(:bill).permit(:name, :total_amount, :due_date, :paid, :shared)
  end
end
