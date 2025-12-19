class ReviewsController < ApplicationController

  def new
    @review = Review.new
    @product = Product.find(params[:product_id])
  end

  def create
    @review = current_user.reviews.new(review_params)
    if @review.save
      redirect_to orders_path, notice: "Відгук додано ✅"
    else
      render :new
    end
  end

  private

  def review_params
    params.require(:review).permit(:product_id, :rating, :content)
  end
end
