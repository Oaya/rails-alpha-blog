class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?
  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def logged_in?
    !!current_user
  end

  def require_user
    if !logged_in?
      flash[:alert] = "You have to be logged In to do the action"
      redirect_to login_path
    end
  end

  def require_same_user
    if current_user != @article.user
      flash[:alert] = "You can only delete or edit your own article"
      redirect_to @article
    end
  end
end
