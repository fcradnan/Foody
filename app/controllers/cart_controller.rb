class CartController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @cart_items = session[:cart] || []
    @dishes = Dish.where(id: @cart_items.map { |item| item["dish_id"] })
  end

  def add_item
    dish_id = params[:dish_id].to_i
    session[:cart] ||= []
    
    # Check if item already exists in cart
    item_index = session[:cart].find_index { |item| item["dish_id"] == dish_id }
    
    if item_index
      session[:cart][item_index]["quantity"] += 1
    else
      session[:cart] << { "dish_id" => dish_id, "quantity" => 1 }
    end
    
    redirect_to cart_show_path, notice: "Item added to cart"
  end

  def remove_item
    dish_id = params[:dish_id].to_i
    session[:cart].delete_if { |item| item["dish_id"] == dish_id }
    
    redirect_to cart_show_path, notice: "Item removed from cart"
  end

  def update_quantity
    dish_id = params[:dish_id].to_i
    quantity = params[:quantity].to_i
    
    item_index = session[:cart].find_index { |item| item["dish_id"] == dish_id }
    
    if item_index && quantity > 0
      session[:cart][item_index]["quantity"] = quantity
      # Force session to recognize the change
      session[:cart] = session[:cart]
    elsif item_index && quantity <= 0
      session[:cart].delete_at(item_index)
    end
    
    respond_to do |format|
      format.html { redirect_to cart_show_path, notice: "Quantity updated successfully" }
      format.json { 
        @cart_items = session[:cart] || []
        @dishes = Dish.where(id: @cart_items.map { |item| item["dish_id"] })
        dish = @dishes.find { |d| d.id == dish_id }
        subtotal = dish.price * quantity
        render json: { 
          success: true, 
          subtotal: subtotal,
          total: calculate_total
        } 
      }
    end
  end

  def checkout
    if session[:cart].blank?
      redirect_to cart_show_path, alert: "Your cart is empty"
      return
    end
    
    # Create a new order
    order = current_user.orders.new(
      status: "pending",
      total_amount: calculate_total,
      delivery_address: current_user.address,
      payment_method: "cash_on_delivery"
    )
    
    if order.save
      # Create order items
      session[:cart].each do |item|
        dish = Dish.find(item["dish_id"])
        order.order_items.create(
          dish_id: dish.id,
          quantity: item["quantity"],
          unit_price: dish.price,
          subtotal: dish.price * item["quantity"]
        )
      end
      
      # Clear cart
      session[:cart] = []
      
      redirect_to order_path(order), notice: "Order placed successfully!"
    else
      redirect_to cart_show_path, alert: "Failed to place order. Please try again."
    end
  end
  
  private
  
  def calculate_total
    total = 0
    cart_items = session[:cart] || []
    dishes = Dish.where(id: cart_items.map { |item| item["dish_id"] })
    
    cart_items.each do |item|
      dish = dishes.find { |d| d.id == item["dish_id"] }
      total += dish.price * item["quantity"] if dish
    end
    
    total
  end
end
