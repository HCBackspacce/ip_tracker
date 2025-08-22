class DashboardController < ApplicationController
  before_action :authenticate_user!

  def show
    @current_ip = get_ip_address
    @logs = AccessLog.all.order(created_at: :desc)
  end
end
