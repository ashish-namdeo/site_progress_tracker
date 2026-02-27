class InstructionsController < ApplicationController
  before_action :authenticate_user!

  def create
    @site = Site.find(params[:site_id])
    @instruction = @site.instructions.build(instruction_params)
    @instruction.created_by_admin = current_user.admin?
    
    if @instruction.save
      redirect_to site_path(@site), notice: 'Instruction sent.'
    else
      redirect_to site_path(@site), alert: 'Failed to send instruction.'
    end
  end

  private

  def instruction_params
    params.require(:instruction).permit(:message, :daily_progress_id)
  end
end
