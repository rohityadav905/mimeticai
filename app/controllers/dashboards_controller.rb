class DashboardsController < ApplicationController
	before_action :authenticate_user!
	respond_to :json, :html, :js
	
	def index
		
	end
end
