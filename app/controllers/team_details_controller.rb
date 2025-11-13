class TeamDetailsController < ApplicationController
	before_action :authenticate_user!
	respond_to :json, :html, :js
	
	def index
		
	end

	def new
		
	end

	def create
		@team_detail = current_user.team_details.update(team_params)			
		render json: @team_detail
	end

	def add_email
    if (params[:email_params][:email].present? && params[:email_params][:role].present?)
    	@role = TeamRole.find(params[:email_params][:role])
      @email = current_user.team_emails.create(email: params[:email_params][:email], role:  @role.name)
    end
    # render json: @email 
  end

  def destroy_email
    @email = TeamEmail.find(params[:id])
    @email.destroy
  end

	private
    def team_params
      params.require(:team_params).permit(:company_name, :company_domain)
    end
end
