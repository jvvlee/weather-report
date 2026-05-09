class OpenWeatherService
    class AddressQueryError < StandardError;end

    def initialize(address_query)
        @address_query = address_query
        @city = Geocoder.search(@address_query).first&.city

        raise AddressQueryError, "Could not find city for address: #{@address_query}" unless @city
    end

    def client
        @client ||= OpenWeather::Client.new(api_key: ENV["OPENWEATHER_API_KEY"])
    end

    def get_forecast(units: "imperial")
        return nil unless @city

        weather_data = client.current_weather(city: @city, units: units)

        Forecast.new(
            city: @city,
            temperature: weather_data.temperature,
            low: weather_data.temp_min,
            high: weather_data.temp_max
        )
    end
end
