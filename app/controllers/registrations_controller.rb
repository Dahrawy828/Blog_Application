class RegistrationsController < ApplicationController
  before_action :user_params, only: [ :create ]
  before_action :edit_user_params, only: [ :update ]
  before_action :update_params, only: [ :update ]
  skip_before_action :authorized, except: %i[ edit update ]

  def new
    @user = User.new
  end

  def create
    # {"email" => "dahrawy@gmail.com", "password" => "password", "password_confirmation" => "password"}
    @user = User.new(user_params)
    if @user.save
      @token = encode_token(user_id: @user.id)
      session[:token] = @token
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Welcome! You have signed up successfully."
    else
      # flash.now[:alert] = "Something was wrong"
      render :new
    end
  end

  def edit
  end

  def update
    if edit_user_params[:current_password]!=""
      if Current.user.present? && Current.user.authenticate(edit_user_params[:current_password])
        if edit_user_params[:password_confirmation]!="" && edit_user_params[:password]==""
          flash[:alert] = "Can't write password confirmation without password"
          render :edit
        else
          if Current.user.update(update_params)
            redirect_to root_path, notice: "Your account has been updated successfully."
          else
            render :edit
          end
        end
      else
        flash[:alert] = "Invalid current password"
        render :edit
      end
    else
      flash[:alert] = "Current password can't be blank. Enter current password to edit or back to go to home page."
      render :edit
    end
  end

  def destroy
    session[:user_id] = nil
    session[:token] = nil
    Current.user.destroy
    redirect_to root_path, notice: "User Account Deleted"
  end

  private
  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :avatar)
  end

  def edit_user_params
    params.require(:user).permit(:name, :password, :password_confirmation, :current_password, :avatar)
  end

  def update_params
    params.require(:user).permit(:name, :password, :password_confirmation, :avatar)
  end
end
