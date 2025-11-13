class HomesController < ApplicationController
  respond_to :json,  :js

  def index    
  
  end

  def waitlist
  	return true
  end

  def agree
  	if session[:user].present?
  		@user = User.where(id: session[:user]["id"])[0]
  		if @user.try(:confirmed_at).present?
  			return true	
  		else
        redirect_to waitlist_homes_path
      end
    else
      redirect_to waitlist_homes_path
  	end
    flash[:notice] = "Need to confirm token from your email"
  end

  def how_it_works
    
  end

  def about
    
  end

  def pricing
    
  end

  def support
    
  end
  
  def contact_us
    
  end

  def terms
    
  end

  def privacy_policy
    
  end

  def user_contact
    flash[:notice] = "Thank you for contacting us"
  end
end
