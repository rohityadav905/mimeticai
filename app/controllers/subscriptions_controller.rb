class SubscriptionsController < ApplicationController
	before_action :authenticate_user!
	respond_to :json, :html, :js
	
	def new
	end

	def create
		begin
		  token = Stripe::Token.create(:card => {:number => params[:subscription][:cardnumber],:exp_month => params[:subscription][:month],:exp_year => params[:subscription][:year],:cvc => params[:subscription][:cvv],:name => params[:subscription][:cardholdername] , :address_line1=> params[:subscription][:billingaddress],:address_city=> params[:subscription][:billercity],:address_zip=>  params[:subscription][:billerzipcode]},)
	   	customer = Stripe::Customer.create(:source => token)
	   	@plan = Plan.where(id: params[:subscription][:plan_id]).first
	   	begin
	   		plan = Stripe::Plan.retrieve(@plan.id.to_s)
	   	rescue
		   	plan = Stripe::Plan.create(:amount => @plan.amount, :interval => @plan.interval, :name => @plan.name, :currency => @plan.currency, :id => @plan.id)
			end
	   	subscription = Stripe::Subscription.create(:customer => customer.id, :plan =>  plan.id)
			if customer.present? & subscription.present?
				subscription_db = current_user.subscriptions.find_or_create_by(plan_id: plan.id, customer_id: customer.id)
		    @type = 'success'
		    @msg = "Your subscription was successfully created."
		    render "new"
		  end
		rescue Stripe::StripeError => e
			@type = 'success'
			@msg = e.message
		end
	end
end
