module ForecastsHelper
  def formatted_temperature(forecast, attribute, system)
    "#{forecast.send(attribute)} #{system == 'metric' ? '°C' : '°F'}"
  end
end