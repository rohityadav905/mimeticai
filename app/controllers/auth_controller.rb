class AuthController < ApplicationController
  def gettoken
    token = get_token_from_code params[:code]
    session[:azure_access_token] = token.token
    session[:user_email] = get_email_from_id_token token.params['id_token']
    if user_signed_in?
      alternate_email = current_user.alternate_emails.where(email: session[:user_email], email_type: "Office 367")[0]
      if !alternate_email.present?
        current_user.alternate_emails.create(email: session[:user_email], email_type: "Office 367")
        flash[:notice]    = "Email is successfully created."
      else
        flash[:notice]    = "Email is already here"
      end
      # redirect_to dashboards_path
      redirect_to new_user_detail_path
    else
      user = User.where(email: session[:user_email])[0]
      if user.present?
        user.save
        if user.confirmed_at.present?
          alternate_email = user.alternate_emails.where(email: session[:user_email], email_type: "Office 367")[0]
          if !alternate_email.present?
            user.alternate_emails.create(email: session[:user_email], email_type: "Office 367")
          end
          user.team_details.create(company_name: "", company_domain: "")
          # flash[:notice]    =    "You are successfully login with Office 367"
          sign_in_and_redirect user, :event => :authentication      
        else
          flash[:notice]    =    "Firstly you need to confirm your email"
          redirect_to new_user_registration_url
        end 
      else
        flash[:notice]    =    "Firstly you need to sign up with MimeticAi and need to confirm you email"
        redirect_to new_user_registration_url
      end
    end
  end
end
