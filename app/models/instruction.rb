class Instruction < ApplicationRecord
  belongs_to :site
  belongs_to :daily_progress, optional: true

  validates :message, presence: true
end
