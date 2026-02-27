class Admin::SitesController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!
  before_action :set_site, only: [:show, :edit, :update, :destroy, :report]

  def index
    @sites = Site.all.order(created_at: :desc)
  end

  def show
    @daily_progresses = @site.daily_progresses.order(date: :desc)
    @instruction = Instruction.new
  end

  def new
    @site = Site.new
    @supervisors = User.supervisors.where(active: true)
  end

  def create
    @site = Site.new(site_params)
    if @site.save
      redirect_to admin_site_path(@site), notice: 'Site was successfully created.'
    else
      @supervisors = User.supervisors.where(active: true)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @supervisors = User.supervisors.where(active: true)
  end

  def update
    if @site.update(site_params)
      redirect_to admin_site_path(@site), notice: 'Site was successfully updated.'
    else
      @supervisors = User.supervisors.where(active: true)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @site.destroy
    redirect_to admin_sites_path, notice: 'Site was successfully deleted.'
  end

  def report
    @daily_progresses = @site.daily_progresses.order(date: :desc)
    render 'sites/report', layout: 'report'
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: 'Access denied.' unless current_user.admin?
  end

  def set_site
    @site = Site.find(params[:id])
  end

  def site_params
    params.require(:site).permit(:name, :location, :client_name, :start_date, :end_date, 
      :contract_value, :target_quantity, :unit, :supervisor_id, :payment_received,
      :site_map, :site_sketch)
  end
end
