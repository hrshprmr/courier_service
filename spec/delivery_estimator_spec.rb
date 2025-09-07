require_relative '../lib/delivery_estimator'

RSpec.describe DeliveryEstimator do
  it "computes delivery cost discount and total cost for packages" do
    pkg = Package.new(id: "PKG1", weight: 10, distance: 100, offer_code: "OFR003")
    estimator = DeliveryEstimator.new(100)
    estimator.estimate([pkg])
    expect(pkg.delivery_cost).to be > 0
    expect(pkg.total_cost).to be <= pkg.delivery_cost
    expect(pkg.discount).to be >= 0
  end
end
