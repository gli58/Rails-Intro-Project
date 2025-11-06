class CitiesController < ApplicationController
  def index
    @cities = City.all.order(:name).page(params[:page]).per(10)
  end

  def show
    @city = City.find(params[:id])
    @restaurants = @city.restaurants.order(rating: :desc).page(params[:page]).per(10)
  end
end
