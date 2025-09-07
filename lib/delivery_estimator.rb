# frozen_string_literal: true
require_relative "package"

class DeliveryEstimator
  def initialize(base_delivery_cost)
    @base_delivery_cost = base_delivery_cost.to_f
  end

  def estimate(packages)
    packages.each do |pkg|
      pkg.apply_costs(@base_delivery_cost)
    end
    packages
  end
end
