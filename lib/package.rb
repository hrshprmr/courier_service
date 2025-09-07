# frozen_string_literal: true
require_relative "offer"

class Package
  attr_reader :id, :weight, :distance, :offer_code
  attr_accessor :delivery_cost, :discount, :total_cost, :estimated_delivery_time

  def initialize(id:, weight:, distance:, offer_code:)
    @id = id
    @weight = weight.to_f
    @distance = distance.to_f
    @offer_code = offer_code&.strip
    @delivery_cost = 0.0
    @discount = 0.0
    @total_cost = 0.0
    @estimated_delivery_time = nil
  end

  def apply_costs(base_delivery_cost)
    @delivery_cost = base_delivery_cost + (@weight * 10.0) + (@distance * 5.0)
    @discount = Offer.calculate_discount(@offer_code, @weight, @distance, @delivery_cost)
    @total_cost = (@delivery_cost - @discount).round(2)
  end
end
