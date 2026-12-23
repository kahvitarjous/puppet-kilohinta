# @summary Price per kilo in EUR/kg: price * 1000 / grams.
#
# Compare grocery and coffee offers by kilohinta instead of pack
# price, so different pack sizes rank fairly. A 450 g coffee bag at
# 5.49 EUR is 12.20 EUR/kg; a 500 g bag at 6.00 EUR is 12.00 EUR/kg.
#
# @param price
#   Pack price in EUR. Must not be negative.
# @param grams
#   Pack weight in grams. Must be positive.
# @return [Float]
#   Price per kilo in EUR/kg.
#
# @example
#   kilohinta::price_per_kilo(5.49, 450)  # => 12.2
#   kilohinta::price_per_kilo(6.00, 500)  # => 12.0
function kilohinta::price_per_kilo(
  Numeric $price,
  Numeric $grams,
) >> Float {
  if $price < 0 {
    fail('kilohinta::price_per_kilo: price must not be negative')
  }
  if $grams <= 0 {
    fail('kilohinta::price_per_kilo: weight in grams must be positive')
  }
  Float($price) * 1000.0 / Float($grams)
}
