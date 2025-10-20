class RestaurantsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_restaurant, only: [:show, :edit, :update, :destroy]
  before_action :authorize_restaurant, only: [:edit, :update, :destroy]
  
   def index
    @categories = Restaurant.distinct.pluck(:category).compact 
    
   
    @restaurants = Restaurant.all

    if params[:category].present?
      @restaurants = @restaurants.where(category: params[:category])
    end

    if params[:query].present?
      @restaurants = @restaurants.where("name LIKE ?", "%#{params[:query]}%")
    end

    if current_user&.restaurant_owner?
      @my_restaurants = Restaurant.where(user_id: current_user.id)
    end
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    @dishes = @restaurant.dishes
  end
  
  def new
    authorize Restaurant
    @restaurant = Restaurant.new
  end
  
  def create
    @restaurant = Restaurant.new(restaurant_params)
    @restaurant.user = current_user
    
    if @restaurant.save
      redirect_to @restaurant, notice: 'Restaurant was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @restaurant.update(restaurant_params)
      redirect_to @restaurant, notice: 'Restaurant was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @restaurant.destroy
    redirect_to restaurants_path, notice: 'Restaurant was successfully deleted.'
  end
  
  private
  
  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
  end
  
  def authorize_restaurant
    unless current_user&.admin? || (current_user&.restaurant_owner? && @restaurant.user_id == current_user.id)
      redirect_to restaurants_path, alert: 'You are not authorized to perform this action.'
    end
  end
  
  def restaurant_params
    params.require(:restaurant).permit(:name, :description, :address, :category, :logo)
  end
end
