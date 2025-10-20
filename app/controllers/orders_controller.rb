class OrdersController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @order = Order.find(params[:id])
    authorize @order
  rescue Pundit::NotAuthorizedError
    redirect_to root_path, alert: "You are not authorized to view this order."
  end
end
