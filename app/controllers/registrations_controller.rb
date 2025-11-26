class RegistrationsController < ApplicationController
  layout "auth"

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      flash[:notice] = "Conta criada com sucesso! Bem-vindo(a) ao Daily Punch."
      redirect_to root_path
    else
      flash.now[:alert] = "Não foi possível criar sua conta. Verifique os erros abaixo."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
