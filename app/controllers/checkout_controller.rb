class CheckoutController < ApplicationController
  before_action :authenticate_user!
  
  def create
    @cart_items = session[:cart] || []
    
    if @cart_items.empty?
      redirect_to cart_show_path, alert: "Your cart is empty"
      return
    end
    
    # Build a simple dummy checkout that creates an order without Stripe
    dishes = Dish.where(id: @cart_items.map { |item| item["dish_id"] })
    total = 0

    @cart_items.each do |item|
      dish = dishes.find { |d| d.id == item["dish_id"] }
      next unless dish
      total += dish.price * item["quantity"]
    end

    order = current_user.orders.new(
      status: "pending",
      total_amount: total,
      delivery_address: current_user.address,
      payment_method: "cash_on_delivery"
    )

    if order.save
      @cart_items.each do |item|
        dish = dishes.find { |d| d.id == item["dish_id"] }
        next unless dish
        order.order_items.create(
          dish_id: dish.id,
          quantity: item["quantity"],
          unit_price: dish.price,
          subtotal: dish.price * item["quantity"]
        )
      end

      # Clear the cart
      session[:cart] = []

      redirect_to order_path(order), notice: "Order placed successfully!"
    else
      redirect_to cart_show_path, alert: "Failed to place order. Please try again."
    end
  end
  
  def success
    @message = "Payment successful! Your order has been placed."
  end
  
  def cancel
    @message = "Payment was cancelled. Your cart items are still available."
  end
end