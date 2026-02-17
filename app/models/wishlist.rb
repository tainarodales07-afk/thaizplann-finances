class Wishlist < ApplicationRecord
  belongs_to :user

  enum :priority, { baixa: 0, media: 1, alta: 2 }, default: :media

  validates :name, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }

  scope :not_purchased, -> { where(purchased: false) }
  scope :purchased, -> { where(purchased: true) }

  # Retorna o emoji baseado na prioridade
  def emoji
    case priority
    when "alta"
      "🔴"
    when "media"
      "🟡"
    else
      "🟢"
    end
  end

  # Retorna a badge de prioridade
  def priority_badge
    case priority
    when "alta"
      { text: "Alta", class: "alta" }
    when "media"
      { text: "Média", class: "media" }
    else
      { text: "Baixa", class: "baixa" }
    end
  end

  # Verifica se pode comprar (baseado em alguma lógica - você pode ajustar)
  def can_afford?(available_budget)
    available_budget >= amount
  end

  # Marca como comprado
  def mark_as_purchased!
    update(purchased: true, purchased_at: Time.current)
  end
end
