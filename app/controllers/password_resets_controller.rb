class PasswordResetsController < ApplicationController
  layout "auth"
  before_action :find_user, only: [:edit, :update]

  def new
  end

  def create
    @user = User.find_by(email: params[:email].downcase.strip)

    if @user
      # TODO: Implementar envio de email com token de recuperação
      flash[:notice] = "Instruções para redefinir sua senha foram enviadas para #{params[:email]}."
      redirect_to login_path
    else
      flash.now[:alert] = "Email não encontrado."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # Token seria verificado aqui
  end

  def update
    if @user.update(password_params)
      flash[:notice] = "Senha redefinida com sucesso!"
      redirect_to login_path
    else
      flash.now[:alert] = "Não foi possível redefinir a senha."
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def find_user
    # TODO: Encontrar usuário por token
    @user = User.find(params[:id]) # Simplificado por enquanto
  end

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end
