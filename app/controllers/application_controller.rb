class ApplicationController < ActionController::Base
  include Authentication
  before_action :resume_session
  include Pundit::Authorization
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

  def pundit_user
    Current.user
  end
  rescue_from Pundit::NotAuthorizedError do
    redirect_back fallback_location: root_path, alert: "У тебя нет доступа к этому действию"
  end
end
