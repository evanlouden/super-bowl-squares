class OmniauthCallbacksController < Devise::OmniauthCallbacksController
  def google_oauth2
    user = User.from_omniauth(request.env.fetch("omniauth.auth"))

    sign_in_and_redirect user, event: :authentication
  rescue ArgumentError, ActiveRecord::RecordInvalid => error
    Rails.logger.warn("Google sign-in failed: #{error.message}")
    redirect_to new_user_session_path, alert: "We couldn't sign you in with Google. Please try again."
  end

  def failure
    redirect_to new_user_session_path, alert: "Google sign-in was cancelled or failed."
  end
end
