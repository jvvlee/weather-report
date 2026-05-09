class Forecast
  include ActiveModel::Model
  include ActiveModel::Attributes

  attr_accessor :temperature, :city, :low,:high

  validates :temperature, :city, :low, :high, presence: true
  validates :temperature, :low, :high, numericality: true
end
