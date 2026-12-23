# @summary Rank offers by kilohinta and report the cheapest per kilo.
#
# Computes EUR/kg (price * 1000 / grams) for every offer with
# kilohinta::price_per_kilo, which validates that prices are not
# negative and weights are positive, then notifies the cheapest
# offer. This class manages no resources other than the optional
# notify, so it is safe to include anywhere.
#
# @param offers
#   Offers to compare, each a hash with name, price (EUR) and
#   grams (pack weight).
# @param notify_results
#   Whether to emit a notify with the cheapest offer.
#
# @example
#   class { 'kilohinta':
#     offers => [
#       { 'name' => 'Kahvi 450 g', 'price' => 5.49, 'grams' => 450 },
#       { 'name' => 'Kahvi 500 g', 'price' => 6.00, 'grams' => 500 },
#     ],
#   }
class kilohinta (
  Array[Struct[{
    name  => String,
    price => Numeric,
    grams => Numeric,
  }]] $offers = [
    { 'name' => 'Esimerkki A 500 g', 'price' => 6.00, 'grams' => 500 },
    { 'name' => 'Esimerkki B 450 g', 'price' => 5.49, 'grams' => 450 },
  ],
  Boolean $notify_results = true,
) {
  $ranked = $offers.map |$offer| {
    $offer + {
      'eur_per_kg' => kilohinta::price_per_kilo(
        $offer['price'], $offer['grams']),
    }
  }

  $cheapest = $ranked.reduce(undef) |$best, $offer| {
    if $best == undef or $offer['eur_per_kg'] < $best['eur_per_kg'] {
      $offer
    } else {
      $best
    }
  }

  if $notify_results and $cheapest != undef {
    notify { 'kilohinta-cheapest':
      message => "Cheapest by kilohinta: ${cheapest['name']} at ${cheapest['eur_per_kg']} EUR/kg",
    }
  }
}
