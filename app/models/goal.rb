class Goal < ApplicationRecord
  belongs_to :user

  enum :priority, { baixa: 0, media: 1, alta: 2 }, default: :media

  validates :name, presence: true
  validates :target_amount, presence: true, numericality: { greater_than: 0 }
  validates :current_amount, numericality: { greater_than_or_equal_to: 0 }

  # Calcula o percentual atingido
  def percentage
    return 0 if target_amount.zero?
    ((current_amount / target_amount) * 100).round
  end

  # Retorna a cor da barra de progresso
  def progress_color
    case percentage
    when 0..25
      "#ff9800" # Laranja
    when 26..50
      "#2196f3" # Azul
    when 51..75
      "#5a7d5a" # Verde médio
    else
      "#c4d82e" # Verde claro
    end
  end

  # Verifica se está atrasada
  def overdue?
    deadline.present? && deadline < Date.today && !completed?
  end
end
