class Admin::InstructionsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!

  def create
    @site = Site.find(params[:site_id])
    @instruction = @site.instructions.build(instruction_params)
    @instruction.user = current_user

    if @instruction.save
      redirect_to admin_site_path(@site), notice: 'Instruction sent to supervisor.'
    else
      redirect_to admin_site_path(@site), alert: 'Message cannot be empty.'
    end
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: 'Access denied.' unless current_user.admin?
  end

  def instruction_params
    params.require(:instruction).permit(:message)
  end
end
