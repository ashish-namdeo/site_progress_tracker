class DailyProgressesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_site
  before_action :set_daily_progress, only: [:show, :edit, :update]
  before_action :authorize_supervisor!, only: [:new, :create, :edit, :update]

  def index
    @daily_progresses = @site.daily_progresses.order(date: :desc)
  end

  def show
  end

  def new
    @daily_progress = @site.daily_progresses.build
  end

  def create
    @daily_progress = @site.daily_progresses.build(daily_progress_params)
    
    if params[:daily_progress][:photos_upload].present?
      params[:daily_progress][:photos_upload].reject(&:blank?).each do |p|
        @daily_progress.photos.build(image: p, photo_type: 'after')
      end
    end

    if @daily_progress.save
      redirect_to site_path(@site), notice: 'Daily progress was successfully logged.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @daily_progress.admin_override = params[:admin_override] if current_user.admin?
    if @daily_progress.update(daily_progress_params)
      if params[:daily_progress][:photos_upload].present?
        params[:daily_progress][:photos_upload].reject(&:blank?).each do |p|
          @daily_progress.photos.create(image: p, photo_type: 'after')
        end
      end
      redirect_to site_path(@site), notice: 'Daily progress was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def authorize_supervisor!
    unless current_user.supervisor?
      redirect_to site_path(@site), alert: 'Only supervisors can log or edit daily progress.'
    end
  end

  def set_site
    @site = Site.find(params[:site_id])
  end

  def set_daily_progress
    @daily_progress = @site.daily_progresses.find(params[:id])
  end

  def daily_progress_params
    params.require(:daily_progress).permit(:date, :work_type, :description, :quantity_completed, 
      :labor_count, :machine_hours, :weather, :labor_cost, :machine_cost, 
      :material_cost, :other_cost, :delay_reason)
  end
end
