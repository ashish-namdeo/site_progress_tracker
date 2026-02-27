class Photo < ApplicationRecord
  belongs_to :daily_progress
  has_one_attached :image

  validates :photo_type, inclusion: { in: %w[before after] }
  validates :image, presence: true
end
