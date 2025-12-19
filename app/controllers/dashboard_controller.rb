class DashboardController < ApplicationController
  before_action :require_login

  def index
    @user = User.find(session[:user_id])
  end

  private

  def require_login
    redirect_to root_path, alert: "Спочатку увійдіть у систему" unless session[:user_id]
  end
end