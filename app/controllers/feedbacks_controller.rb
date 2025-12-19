class FeedbacksController < ApplicationController
  before_action :require_admin, only: :index

  def new
    @feedback = Feedback.new
  end

  def create
    @feedback = Feedback.new(feedback_params)
    if @feedback.save
      redirect_to root_path, notice: "Дякуємо за звернення 💌"
    else
      render :new
    end
  end

  def index
    @feedbacks = Feedback.order(created_at: :desc)
  end

  private

  def feedback_params
    params.require(:feedback).permit(:name, :email, :message)
  end

  def require_admin
    redirect_to root_path unless admin?
  end
end
