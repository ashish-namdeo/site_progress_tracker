class SitesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_site, only: [:show, :report]

  def index
    @sites = current_user.admin? ? Site.all : current_user.sites
  end

  def show
    @daily_progresses = @site.daily_progresses.order(date: :desc)
  end

  def report
    @week_end   = Date.today
    @week_start = @week_end - 6.days
    @daily_progresses = @site.daily_progresses
                              .where(date: @week_start..@week_end)
                              .order(date: :desc)
    render layout: 'report'
  end

  private

  def set_site
    @site = current_user.admin? ? Site.find(params[:id]) : current_user.sites.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to sites_path, alert: 'Site not found or access denied.'
  end
end
