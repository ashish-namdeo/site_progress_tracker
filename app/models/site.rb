class Site < ApplicationRecord
  belongs_to :supervisor, class_name: 'User', optional: true
  has_many :daily_progresses, dependent: :destroy
  has_many :instructions, dependent: :destroy
  has_one_attached :site_map
  has_one_attached :site_sketch

  validates :name, presence: true
  validates :contract_value, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :target_quantity, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :payment_received, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def progress_percentage
    return 0 if target_quantity.to_f.zero?
    (daily_progresses.sum(:quantity_completed) / target_quantity.to_f * 100).round(2)
  end

  def total_expenses
    daily_progresses.sum(:total_cost)
  end

  def estimated_profit
    return 0 if contract_value.nil?
    contract_value - total_expenses
  end

  def outstanding_receivable
    (contract_value || 0) - (payment_received || 0)
  end

  def labor_productivity
    total_qty = daily_progresses.sum(:quantity_completed)
    total_labor = daily_progresses.sum(:labor_count)
    return 0 if total_labor.zero?
    (total_qty / total_labor.to_f).round(2)
  end

  def delayed?
    # Simple logic: if no entry in last 2 days and progress < 100
    return false if progress_percentage >= 100
    last_log = daily_progresses.order(date: :desc).first
    last_log.nil? || last_log.date < 2.days.ago
  end
end
