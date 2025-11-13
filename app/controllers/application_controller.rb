class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  helper_method :resource, :resource_name, :devise_mapping
  include AuthHelper

  def resource_name
    :user
  end

  def resource
    @resource ||= User.new
  end

  def devise_mapping
    @devise_mapping ||= Devise.mappings[:user]
  end

	def sign_in_and_redirect(resource_or_scope, *args)
    options  = args.extract_options!
    scope    = Devise::Mapping.find_scope!(resource_or_scope)
    resource = args.last || resource_or_scope
    sign_in(scope, resource, options)
    redirect_to dashboards_path
    # redirect_to after_sign_in_path_for(resource)
  end


  # def after_sign_in_path_for(resource_or_scope)
  # 	sign_in dashboards_path
  #   # stored_location_for(resource_or_scope) || signed_in_root_path(resource_or_scope)
  #   # signed_in_root_path(resource_or_scope)
  # end
end
