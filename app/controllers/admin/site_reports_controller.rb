class Admin::SiteReportsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!

  def weekly_summary
    @sites = Site.all
    @start_date = 1.week.ago.beginning_of_day
    @end_date = Time.now.end_of_day
    
    @weekly_data = @sites.map do |site|
      logs = site.daily_progresses.where(date: @start_date..@end_date)
      {
        site: site,
        total_qty: logs.sum(:quantity_completed),
        total_cost: logs.sum(:total_cost),
        log_count: logs.count
      }
    end
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: 'Access denied.' unless current_user.admin?
  end
end
