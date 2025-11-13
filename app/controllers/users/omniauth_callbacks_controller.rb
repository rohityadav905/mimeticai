class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  def google_oauth2
    data = request.env["omniauth.auth"].info
    if user_signed_in?
      alternate_email = current_user.alternate_emails.where(email: data["email"], email_type: "Google").first
      if !alternate_email.present?
        current_user.alternate_emails.create(email: data["email"], email_type: "Google")
        flash[:notice]    = "Email is successfully created."
      else
        flash[:notice]    = "Email is already here"
      end
      # redirect_to dashboards_path
      redirect_to new_user_detail_path
    else
      user = User.where(email: data["email"]).first
      if user.present?
        user.name         =    data["name"]
        user.first_name   =    data["first_name"]
        user.last_name    =    data["last_name"]
        user.password     =    Devise.friendly_token[0,20]
        user.save
        if user.confirmed_at.present?
          alternate_email = user.alternate_emails.where(email: data["email"], email_type: "Google").first
          if !alternate_email.present?
            user.alternate_emails.create(email: data["email"], email_type: "Google")
          end
          user.team_details.create(company_name: "", company_domain: "")
          # flash[:notice]    =    "You are successfully login with Google"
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