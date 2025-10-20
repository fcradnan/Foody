class DishesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_restaurant
  before_action :authorize_restaurant_owner
  before_action :set_dish, only: [:edit, :update, :destroy]

  def new
    @dish = @restaurant.dishes.new
  end

  def create
    @dish = @restaurant.dishes.new(dish_params)
    
    if @dish.save
      redirect_to restaurant_path(@restaurant), notice: "Dish was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @dish.update(dish_params)
      redirect_to restaurant_path(@restaurant), notice: "Dish was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @dish.destroy
    redirect_to restaurant_path(@restaurant), notice: "Dish was successfully deleted."
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def set_dish
    @dish = @restaurant.dishes.find(params[:id])
  end

  def authorize_restaurant_owner
    unless current_user == @restaurant.user
      redirect_to restaurants_path, alert: "You are not authorized to manage dishes for this restaurant."
    end
  end

  def dish_params
    params.require(:dish).permit(:name, :description, :price, :category, :image)
  end
end