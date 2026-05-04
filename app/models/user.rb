class User < ApplicationRecord
  include PublicUid::ModelConcern

  # Include default devise modules. Others available are:
  # :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :confirmable

  validates :email, presence: true, uniqueness: true

  scope :admin, -> { where(role: "admin") }
  scope :regular, -> { where.not(role: "admin") }

  def admin?
    role == "admin"
  end
end
