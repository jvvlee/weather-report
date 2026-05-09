class Forecast
  include ActiveModel::Model
  include ActiveModel::Attributes

  attr_accessor :temperature, :city, :low, :high, :system

  validates :temperature, :city, :low, :high, :system, presence: true
  validates :temperature, :low, :high, numericality: true
end
