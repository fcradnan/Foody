# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [:create]
  before_action :configure_account_update_params, only: [:update]

  # GET /resource/sign_up
  def new
    @user_roles = [
      ['Customer', 'customer'],
      ['Restaurant Owner', 'restaurant_owner'],
      ['Delivery Rider', 'rider']
    ]
    super
  end

  # POST /resource
  def create
    super
  end

  # GET /resource/edit
  def edit
    super
  end

  # PUT /resource
  def update
    super
  end

  protected

  # If you have extra params to permit, append them to the sanitizer.
  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:role, :name, :phone, :address, :profile_picture])
  end

  # If you have extra params to permit, append them to the sanitizer.
  def configure_account_update_params
    devise_parameter_sanitizer.permit(:account_update, keys: [:role, :name, :phone, :address, :profile_picture])
  end

  # The path used after sign up.
  def after_sign_up_path_for(resource)
    case resource.role
    when 'customer'
      restaurants_path
    when 'restaurant_owner'
      restaurant_owner_root_path
    when 'rider'
      rider_root_path
    when 'admin'
      admin_root_path
    else
      root_path
    end
  end
end
