class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  helper_method :current_page_title

  private

  def require_admin!
    return if current_user&.admin?

    redirect_to root_path, alert: "Only admins can access that page."
  end

  def current_page_title
    "Cafeture"
  end
end

