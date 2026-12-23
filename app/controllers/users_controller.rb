class UsersController < ApplicationController
  before_action :check_current_user, only: [:show]
  before_action :authenticate_user!, only: [:edit, :update]

  def show
    @form = Forms::FindGameForm.new
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    if @user.update(profile_params)
      redirect_to user_path(@user), notice: "Nickname updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:user).permit(:name)
  end
end
