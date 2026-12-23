# @summary True when offer A is strictly cheaper per kilo than offer B.
#
# @param price_a Pack price of offer A in EUR (>= 0).
# @param grams_a Pack weight of offer A in grams (> 0).
# @param price_b Pack price of offer B in EUR (>= 0).
# @param grams_b Pack weight of offer B in grams (> 0).
# @return [Boolean]
#
# @example
#   kilohinta::is_cheaper(6.00, 500, 5.49, 450)  # => true
function kilohinta::is_cheaper(
  Numeric $price_a,
  Numeric $grams_a,
  Numeric $price_b,
  Numeric $grams_b,
) >> Boolean {
  kilohinta::price_per_kilo($price_a, $grams_a)
    < kilohinta::price_per_kilo($price_b, $grams_b)
}
