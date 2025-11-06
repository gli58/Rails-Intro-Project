class RestaurantsController < ApplicationController
  def index
    if params[:city_id]
      @city = City.find(params[:city_id])
      @restaurants = @city.restaurants.order(rating: :desc).page(params[:page]).per(10)
    else
      @restaurants = Restaurant.all.order(rating: :desc).page(params[:page]).per(10)
    end
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    @reviews = @restaurant.reviews.order(created_at: :desc).page(params[:page]).per(5)
  end

  def search
    @restaurants = Restaurant.all
    if params[:city_id].present? && params[:city_id] != ""
      @restaurants = @restaurants.where(city_id: params[:city_id])
    end
    if params[:query].present?
      @restaurants = @restaurants.where("name LIKE ? OR cuisine LIKE ?",
                                       "%#{params[:query]}%",
                                       "%#{params[:query]}%")
    end
    @restaurants = @restaurants.order(rating: :desc).page(params[:page]).per(10)
    render :index
  end
end
