class AccessLogsController < ApplicationController
  before_action :authenticate_user!

  def destroy
    log = AccessLog.find(params[:id])
    log.destroy
    redirect_back fallback_location: root_path, notice: "Log deleted successfully."
  end
end
