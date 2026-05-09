class OpenWeatherService
    class AddressQueryError < StandardError;end

    def initialize(address_query)
        @address_query = address_query
        geocoder_result = Geocoder.search(@address_query)
        @zip = geocoder_result.first&.postal_code
        @city = geocoder_result.first&.city

        raise AddressQueryError, "Could not find city for address: #{@address_query}" unless @city
    end

    def client
        @client ||= OpenWeather::Client.new(api_key: ENV["OPENWEATHER_API_KEY"])
    end

    # Get the current weather forecast for the city associated with the provided address.
    def get_forecast(units: "imperial")
        return nil unless @city

        weather_data = client.current_weather(city: @city, units: units)

        Forecast.new(
            city: @city,
            temperature: weather_data.dig("main", "temp"),
            low: weather_data.dig("main", "temp_min"),
            high: weather_data.dig("main", "temp_max"),
            system: units
        )
    end
end
