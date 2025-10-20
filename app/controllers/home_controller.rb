class HomeController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]
  
  def index
    @restaurants = Restaurant.all.limit(6) if Restaurant.any?
  end
end
