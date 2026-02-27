class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum role: { admin: 0, supervisor: 1 }

  has_many :sites, foreign_key: :supervisor_id, dependent: :nullify
  
  validates :name, presence: true
  validates :role, presence: true

  scope :supervisors, -> { where(role: :supervisor) }

  def active_for_authentication?
    super && active?
  end

  def inactive_message
    active? ? super : :account_inactive
  end
end
