class SessionsController < ApplicationController
  def new
  end

 def create
  user = User.find_by(name: params[:name])

  if user&.authenticate(params[:password])
    session[:user_id] = user.id
    redirect_to dashboard_path, notice: "Ви успішно увійшли"
  else
    flash.now[:alert] = "Невірне ім'я або пароль"
    render :new, status: :unprocessable_entity
  end
end

  def destroy
    session[:user_id] = nil
    redirect_to dashboard_path, notice: "Ви вийшли з системи"
  end
end
