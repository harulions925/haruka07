class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = User.find(params[:id])
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])

    if @user.update(user_params)
      flash[:notice] = "プロフィールを更新しました"
      redirect_to user_path(@user)
    else
      flash[:notice] = "プロフィールを更新できませんでした"
      render "edit", status: :unprocessable_entity
    end
  end

  private

  def user_params
    params
      .require(:user)
      .permit(:name, :profile, :avatar)
  end
end
