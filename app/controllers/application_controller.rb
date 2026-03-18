class ApplicationController < ActionController::Base
  helper_method :current_user

  def current_user
    return User.find_by({ "id" => session["user_id"] })
  end

  def require_login
    if current_user == nil
      redirect_to "/login"
    end
  end
end

