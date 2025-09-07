# frozen_string_literal: true
require 'set'
require_relative "vehicle"

class ShipmentPlanner
  def initialize(packages:, vehicles:, speed:)
    @packages = packages.dup
    @vehicles = vehicles
    @speed = speed.to_f
  end

  def plan!
    remaining = @packages.dup
    assignments = []

    while remaining.any?
      vehicle = @vehicles.min_by(&:available_at)
      current_time = vehicle.available_at

      shipment = best_shipment_for_capacity(remaining, vehicle.max_load)

      if shipment.empty?
        heavy = remaining.select { |p| p.weight > vehicle.max_load }
        if heavy.any?
          heavy.each do |p|
            p.estimated_delivery_time = nil
            remaining.delete(p)
          end
          next
        else
          break
        end
      end

      max_distance = shipment.map(&:distance).max
      trip_time = (max_distance / @speed) * 2.0
      arrival_times = {}
      shipment.each do |p|
        arrival_times[p.id] = (current_time + (p.distance / @speed)).round(2)
        p.estimated_delivery_time = arrival_times[p.id]
      end

      vehicle.available_at = (current_time + trip_time).round(2)
      shipment.each { |p| remaining.delete(p) }

      assignments << {
        vehicle: vehicle,
        packages: shipment,
        start_time: current_time.round(2),
        trip_time: trip_time.round(2),
        arrival_times: arrival_times
      }
    end

    assignments
  end

  private

  def best_shipment_for_capacity(remaining, capacity)
    n = remaining.size
    best = []
    best_total_weight = -1.0
    best_max_distance = nil

    n.downto(1) do |k|
      found_any = false
      remaining.combination(k).each do |comb|
        total_w = comb.sum(&:weight)
        next if total_w > capacity
        found_any = true
        if total_w > best_total_weight
          best = comb
          best_total_weight = total_w
          best_max_distance = comb.map(&:distance).max
        elsif total_w == best_total_weight
          comb_max_dist = comb.map(&:distance).max
          if best_max_distance.nil? || comb_max_dist < best_max_distance
            best = comb
            best_max_distance = comb_max_dist
          end
        end
      end
      break if found_any
    end

    best
  end
end
