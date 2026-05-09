require 'rails_helper'

RSpec.describe OpenWeatherService, type: :service do
  let(:address_query) { '70 Washington Square South, New York, NY 10012' }
  let(:geocoder_result) { double(city: 'New York') }

  describe 'initialization' do
    it 'sets the address query and the city from the address query' do
      allow(Geocoder).to receive(:search).with(address_query).and_return([ geocoder_result ])
      service = OpenWeatherService.new(address_query)

      expect(service.instance_variable_get(:@address_query)).to eq(address_query)
      expect(service.instance_variable_get(:@city)).to eq('New York')
    end

    it 'raises an exception if the address query does not return a city' do
      allow(Geocoder).to receive(:search).with(address_query).and_return([])
      expect { OpenWeatherService.new(address_query) }.to raise_error(OpenWeatherService::AddressQueryError)
    end
  end

  describe '#get_forecast' do
    before do
      allow(Geocoder).to receive(:search).with(address_query).and_return([ geocoder_result ])
      allow(OpenWeather::Client).to receive(:new).and_return(
        double(current_weather: double(temperature: 70, temp_min: 60, temp_max: 80))
      )
    end

    it 'returns the forecast for the city' do
      service = OpenWeatherService.new(address_query)
      expect(service.get_forecast).to be_a(Forecast)
    end
  end
end
