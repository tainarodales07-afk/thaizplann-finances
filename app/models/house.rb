class House < ApplicationRecord
  has_many :house_members, dependent: :destroy
  has_many :users, through: :house_members
  has_many :bills, dependent: :destroy  # <- PRECISA TER ESTA LINHA

  validates :name, presence: true

  before_create :generate_invite_token

  private

  def generate_invite_token
    self.invite_token = SecureRandom.urlsafe_base64(20)
  end
end
