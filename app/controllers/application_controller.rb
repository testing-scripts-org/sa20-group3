class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_current_user

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActionController::ParameterMissing, with: :parameter_missing

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username, :email, :first_name, :last_name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:username, :email, :first_name, :last_name])
  end

  def set_current_user
    @current_user = current_user if user_signed_in?
  end

  private

  def record_not_found
    render json: { error: 'Record not found' }, status: :not_found
  end

  def parameter_missing
    render json: { error: 'Required parameter missing' }, status: :bad_request
  end
end
