# frozen_string_literal: true

class Offer
  OfferRule = Struct.new(:code, :discount_pct, :min_weight, :max_weight, :min_distance, :max_distance)

  RULES = [
    OfferRule.new("OFR001", 10.0, 70, 200, 0, 200),
    OfferRule.new("OFR002", 7.0, 100, 250, 50, 150),
    OfferRule.new("OFR003", 5.0, 10, 150, 50, 250)
  ].freeze

  def self.valid_codes
    RULES.map(&:code)
  end

  # returns discount amount (not percent)
  def self.calculate_discount(code, weight, distance, delivery_cost)
    rule = RULES.find { |r| r.code == code }
    return 0.0 unless rule

    weight_ok = (rule.min_weight..rule.max_weight).cover?(weight)
    distance_ok = (rule.min_distance..rule.max_distance).cover?(distance)
    if weight_ok && distance_ok
      (delivery_cost * (rule.discount_pct / 100.0)).round(2)
    else
      0.0
    end
  end
end
