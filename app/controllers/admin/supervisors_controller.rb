class Admin::SupervisorsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!
  before_action :set_supervisor, only: [:show, :edit, :update, :toggle_active]

  def index
    @supervisors = User.supervisors.order(created_at: :desc)
  end

  def new
    @supervisor = User.new(role: :supervisor)
  end

  def create
    @supervisor = User.new(supervisor_params)
    @supervisor.role = :supervisor
    if @supervisor.save
      redirect_to admin_supervisors_path, notice: 'Supervisor created successfully.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @supervisor.update(supervisor_params)
      redirect_to admin_supervisors_path, notice: 'Supervisor updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def toggle_active
    @supervisor.update(active: !@supervisor.active)
    status = @supervisor.active ? 'activated' : 'deactivated'
    redirect_to admin_supervisors_path, notice: "Supervisor #{status} successfully."
  end

  private

  def authorize_admin!
    unless current_user.admin?
      redirect_to dashboard_path, alert: 'Access denied.'
    end
  end

  def set_supervisor
    @supervisor = User.supervisors.find(params[:id])
  end

  def supervisor_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :active)
  end
end
