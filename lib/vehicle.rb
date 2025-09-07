# frozen_string_literal: true
class Vehicle
  attr_reader :id, :max_load, :speed
  attr_accessor :available_at

  def initialize(id:, max_load:, speed:)
    @id = id
    @max_load = max_load.to_f
    @speed = speed.to_f
    @available_at = 0.0
  end
end
