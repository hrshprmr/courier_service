#!/usr/bin/env ruby
# frozen_string_literal: true
require_relative "lib/package"
require_relative "lib/courier_service"

input_lines = ARGF.read.split("\n").map(&:strip).reject(&:empty?)
if input_lines.empty?
  puts "No input provided. Provide input as described in README."
  exit 1
end

first = input_lines.shift.split
base_cost = first[0].to_f
num_packages = first[1].to_i

packages = []
num_packages.times do
  line = input_lines.shift
  raise "Insufficient package lines" unless line
  parts = line.split
  id = parts[0]
  weight = parts[1]
  distance = parts[2]
  offer = parts[3] || "NA"
  packages << Package.new(id: id, weight: weight, distance: distance, offer_code: offer)
end

last = input_lines.shift
unless last
  puts "Missing vehicles line: no_of_vehicles max_speed max_carriable_weight"
  exit 1
end
nv, max_speed, max_load = last.split
service = CourierService.new(
  base_cost: base_cost,
  packages: packages,
  num_vehicles: nv.to_i,
  max_speed: max_speed.to_f,
  max_carriable_weight: max_load.to_f
)

service.run!

packages.each do |p|
  edt = p.estimated_delivery_time ? format('%.2f', p.estimated_delivery_time) : "NA"
  puts "#{p.id} #{(p.discount).to_i} #{(p.total_cost).to_i} #{edt}"
end
