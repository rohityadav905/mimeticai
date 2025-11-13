class UserDetailsController < ApplicationController
	before_action :authenticate_user!
  respond_to :json,  :js

	def index
		
	end

	def new
		@user_detail = User.new
	end

	def create
    # if params[:timezone].present?
    #   @user_detail = current_user.update(time_zone: params[:timezone][:time_zone])
    # if params[:address][:office_address].present?
      # @user_detail = current_user.update(office_address: params[:address][:office_address], city: params[:address][:city], state: params[:address][:state], country: params[:address][:country])
    # else
      @user_detail = current_user.update(user_params)
    # end
    render json: @user_detail 
  end

  def destroy
    @alternate_email = AlternateEmail.find(params[:id])
    @alternate_email.destroy
  end

  def destroy_contact
    @contact = Contact.find(params[:id])
    @contact.destroy
  end

  def add_my_calendar
    @my_calendar = AlternateEmail.find(params[:my_calendar][:my_calendar])
    if @my_calendar.my_calendar == false
      @my_calendar.update(:my_calendar => true)
    else
      @my_calendar.update(:my_calendar => false)
    end
  end

  def add_my_birthday
    @my_birthday = AlternateEmail.find(params[:my_birthday][:my_birthday])
    if @my_birthday.my_birthday == false
      @my_birthday.update(:my_birthday => true)
    else
      @my_birthday.update(:my_birthday => false)
    end
  end

  def add_contact
    unless  params[:contact_params][:contact_name].blank?
      if (params[:contact_params][:contact_type] == ContactType.where(:name => "Mobile").first.id.to_s) 
        @contact = current_user.contacts.create(contact_type_id: params[:contact_params][:contact_type], contact_name: params[:contact_params][:contact_name], calling_code: params[:contact_params][:calling_code])  
      else
        @contact = current_user.contacts.create(contact_type_id: params[:contact_params][:contact_type], contact_name: params[:contact_params][:contact_name], calling_code: '')
      end
    end
    # render json: @contact 
  end

  private
    def user_params
      params.require(:user_params).permit(:first_name, :last_name, :company_name, :office_address, :city, :state, :country)
    end
end
