require 'rails_helper'

RSpec.describe Forecast, type: :model do
  describe 'attributes' do
    it 'has temperature, city, low, and high attributes' do
      forecast = Forecast.new

      expect(forecast).to respond_to(:temperature)
      expect(forecast).to respond_to(:city)
      expect(forecast).to respond_to(:low)
      expect(forecast).to respond_to(:high)
    end

    it 'validates presence of temperature, city, low, and high' do
      forecast = Forecast.new

      expect(forecast).not_to be_valid
      expect(forecast.errors[:temperature]).to include("can't be blank")
      expect(forecast.errors[:city]).to include("can't be blank")
      expect(forecast.errors[:low]).to include("can't be blank")
      expect(forecast.errors[:high]).to include("can't be blank")
    end

    it 'validates numericality of temperature, low, and high' do
      forecast = Forecast.new(temperature: 'hot', city: 'New York', low: 'cold', high: 'hot')

      expect(forecast).not_to be_valid
      expect(forecast.errors[:temperature]).to include("is not a number")
      expect(forecast.errors[:low]).to include("is not a number")
      expect(forecast.errors[:high]).to include("is not a number")
    end
  end
end
