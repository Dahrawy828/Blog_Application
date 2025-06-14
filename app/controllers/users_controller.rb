class UsersController < ApplicationController
  before_action :set_user

  def profile
    @posts = @user.posts.order(created_at: :desc)
  end

  private
  def set_user
    @user = User.find(params[:id])
  end
end
