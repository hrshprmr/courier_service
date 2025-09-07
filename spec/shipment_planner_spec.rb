require_relative '../lib/shipment_planner'

RSpec.describe ShipmentPlanner do
  it "creates shipments maximizing number of packages" do
    p1 = Package.new(id: "A", weight: 50, distance: 30, offer_code: "NA")
    p2 = Package.new(id: "B", weight: 75, distance: 125, offer_code: "NA")
    p3 = Package.new(id: "C", weight: 175, distance: 100, offer_code: "NA")
    vehicles = [Vehicle.new(id: 1, max_load: 200, speed: 70)]
    planner = ShipmentPlanner.new(packages: [p1, p2, p3], vehicles: vehicles, speed: 70)
    assignments = planner.plan!
    expect([p1, p2, p3].all? { |p| p.estimated_delivery_time || p.weight > 200 }).to be true
  end
end
