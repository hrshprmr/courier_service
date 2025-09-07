# frozen_string_literal: true
require_relative "delivery_estimator"
require_relative "shipment_planner"
require_relative "vehicle"

class CourierService
  def initialize(base_cost:, packages:, num_vehicles:, max_speed:, max_carriable_weight:)
    @base_cost = base_cost.to_f
    @packages = packages
    @num_vehicles = num_vehicles.to_i
    @max_speed = max_speed.to_f
    @max_carriable_weight = max_carriable_weight.to_f
  end

  def run!
    estimator = DeliveryEstimator.new(@base_cost)
    estimator.estimate(@packages)

    vehicles = (1..@num_vehicles).map do |i|
      Vehicle.new(id: i, max_load: @max_carriable_weight, speed: @max_speed)
    end

    planner = ShipmentPlanner.new(packages: @packages.dup, vehicles: vehicles, speed: @max_speed)
    planner.plan!

    @packages
  end
end
