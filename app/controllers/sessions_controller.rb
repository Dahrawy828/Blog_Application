class SessionsController < ApplicationController
  skip_before_action :authorized

  def new
  end

  def create
    user = User.find_by(email: params[:email])
    if user.present? && user.authenticate(params[:password])
      @token = encode_token(user_id: user.id)
      session[:token] = @token
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully"
    else
      flash[:alert] = "Invalid email or password"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    session[:token] = nil
    redirect_to root_path, notice: "Logged out"
  end
end
