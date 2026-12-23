# kilohinta (Puppet module)

Price-per-kilo (kilohinta) functions for Puppet >= 7. Compare grocery
and coffee offers by EUR/kg instead of pack price, so a 450 g bag and
a 500 g bag can be ranked fairly: `EUR/kg = price * 1000 / grams`.

Version 1.0.0, MIT licensed. No module dependencies.

## Functions

```puppet
kilohinta::price_per_kilo(5.49, 450)        # => 12.2 EUR/kg
kilohinta::price_per_kilo(6.00, 500)        # => 12.0 EUR/kg
kilohinta::is_cheaper(6.00, 500, 5.49, 450) # => true
```

Both functions fail compilation on invalid input (negative price or
non-positive grams) with a clear message.

## Class

The `kilohinta` class ranks a list of offers and notifies the
cheapest per kilo; it manages no other resources:

```puppet
class { 'kilohinta':
  offers => [
    { 'name' => 'Kahvi 450 g', 'price' => 5.49, 'grams' => 450 },
    { 'name' => 'Kahvi 500 g', 'price' => 6.00, 'grams' => 500 },
  ],
}
```

See `examples/init.pp` for a runnable example
(`puppet apply --modulepath .. examples/init.pp` from a checkout named
`kilohinta`).

## Tests

```sh
bundle exec rspec spec/functions/price_per_kilo_spec.rb
```

For live Finnish coffee offers compared by kilohinta, see the [Kahvi Tarjous kilohintalaskuri](https://kahvitarjous.com/kahvin-kilohinta/).
