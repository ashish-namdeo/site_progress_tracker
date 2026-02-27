class DashboardsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!, only: [:admin]
  before_action :authorize_supervisor!, only: [:supervisor]

  def index
    if current_user.admin?
      redirect_to admin_root_path
    else
      redirect_to supervisor_root_path
    end
  end

  def admin
    @sites = Site.all
    @active_sites_count = Site.all.count
    @delayed_sites_count = Site.all.select(&:delayed?).count
    @total_expenses_month = DailyProgress.where(date: Time.now.beginning_of_month..Time.now.end_of_month).sum(:total_cost)
    @total_contract_value = Site.all.sum(:contract_value)
    @total_received = Site.all.sum(:payment_received)
    @total_outstanding = @total_contract_value - @total_received
    
    sites_with_entry_today = DailyProgress.where(date: Date.today).pluck(:site_id).uniq.count
    @reporting_compliance = @active_sites_count.positive? ? (sites_with_entry_today.to_f / @active_sites_count * 100).round(2) : 0
    render :index
  end

  def supervisor
    @sites = current_user.sites
    @active_sites_count = @sites.count
    @total_expenses = @sites.sum(&:total_expenses)
    render :index
  end

  private

  def authorize_admin!
    redirect_to supervisor_root_path, alert: 'Access denied.' unless current_user.admin?
  end

  def authorize_supervisor!
    redirect_to admin_root_path, alert: 'Access denied.' unless current_user.supervisor?
  end
end
