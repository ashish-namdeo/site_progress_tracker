class DailyProgress < ApplicationRecord
  belongs_to :site
  has_many :photos, dependent: :destroy
  has_many :instructions, dependent: :destroy

  accepts_nested_attributes_for :photos

  validates :date, presence: true
  validates :work_type, presence: true
  validates :quantity_completed, presence: true
  
  validate :at_least_one_photo, on: :create
  validate :one_entry_per_day, on: :create
  validate :within_48_hours, on: :update, unless: :admin_override?
  validate :delay_reason_required_if_zero_qty

  before_save :calculate_total_cost

  attr_accessor :admin_override

  def daily_expense
    labor_cost.to_f + machine_cost.to_f + material_cost.to_f + other_cost.to_f
  end

  private

  def calculate_total_cost
    self.total_cost = daily_expense
  end

  def at_least_one_photo
    if photos.empty? && active_storage_blobs_check
      errors.add(:base, "Minimum 1 photo required for daily proof")
    end
  end

  def active_storage_blobs_check
    # In a real app, we'd check if attachments are being added in the transaction
    # For now, we'll let the controller handle complex validation if needed
    true 
  end

  def one_entry_per_day
    if DailyProgress.exists?(site_id: site_id, date: date)
      errors.add(:date, "already has an entry for this site. Only one entry per day is allowed.")
    end
  end

  def within_48_hours
    if created_at < 48.hours.ago
      errors.add(:base, "Entries cannot be edited after 48 hours without admin override.")
    end
  end

  def delay_reason_required_if_zero_qty
    if quantity_completed.to_f <= 0 && delay_reason.blank?
      errors.add(:delay_reason, "must be specified if quantity completed is zero or less.")
    end
  end

  def admin_override?
    admin_override == "1" || admin_override == true
  end
end
