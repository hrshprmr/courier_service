require_relative '../lib/offer'

RSpec.describe Offer do
  it "applies OFR001 when criteria match" do
    delivery_cost = 100 + (80 * 10) + (100 * 5)
    disc = Offer.calculate_discount("OFR001", 80, 100, delivery_cost)
    expect(disc).to be > 0
  end

  it "returns 0 when code invalid" do
    expect(Offer.calculate_discount("INVALID", 50, 50, 200)).to eq(0.0)
  end

  it "returns 0 when criteria not met" do
    delivery_cost = 200
    expect(Offer.calculate_discount("OFR002", 50, 200, delivery_cost)).to eq(0.0)
  end
end
