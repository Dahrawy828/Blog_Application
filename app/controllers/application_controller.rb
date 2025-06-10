class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :set_current_user
  before_action :authorized

  def set_current_user
    if session[:user_id]
      Current.user = User.find_by(id: session[:user_id])
    end
  end

  def encode_token(payload)
        JWT.encode(payload, 'helloWorld828') 
  end

  def decoded_token
      begin
          @token = session[:token]
          JWT.decode(@token, 'helloWorld828', true, algorithm: 'HS256')
      rescue JWT::DecodeError
          nil
      end
  end

  def current_user 
      if decoded_token
          user_id = decoded_token[0]['user_id']
          @user = User.find_by(id: user_id)
      end
  end

  def authorized
      unless !!current_user
      redirect_to sign_in_path, notice: "Please log in"
      end
  end

end
