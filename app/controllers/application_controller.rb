class ApplicationController < ActionController::Base
  require 'socket'
  protect_from_forgery with: :exception
  after_action :log_ip!, if: :log_ip_required?
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected
  def configure_permitted_parameters
    # Sign up
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
  end

  private
  def log_ip_required?
    devise_controller? && (action_name == "create") &&
      (controller_name == "sessions" || controller_name == "registrations")
  end

  def log_ip!
    return unless current_user
    AccessLog.create!(
      user: current_user,
      ip: get_ip_address || request.remote_ip,
      path: request.fullpath.to_s.first(200),
      user_agent: request.user_agent.to_s.first(200)
    )
  rescue
    nil
  end

  def get_ip_address
    Socket.ip_address_list.detect do |addr|
      addr.ipv4? && !addr.ipv4_loopback?
    end&.ip_address
  end
end
