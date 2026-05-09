class ForecastsController < ApplicationController
  def index; end

  def search
    zip_code = Geocoder.search(forecast_params[:address]).first&.postal_code

    if zip_code.nil?
      flash[:alert] = "Unable to find a zip code for the provided address."
      return redirect_to forecasts_path
    end

    redirect_to forecast_path(zip_code: zip_code, address: forecast_params[:address]) if zip_code.present?
  end

  def show
    zip_code = params[:zip_code]
    address = params[:address]

    # Cache the forecast for a given zip code to avoid hitting the OpenWeather API on every request.
    @cached = Rails.cache.fetch("forecast/#{zip_code}", expires_in: 30.minutes) do
      forecast = OpenWeatherService.new(address).get_forecast

      { forecast: forecast, cached_at: Time.current }
    end

    @forecast = @cached[:forecast]
    @cached_at = @cached[:cached_at]
  end

  private

  def forecast_params
    params.permit(:address)
  end
end
