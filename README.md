# CostPerUse

Buy-once-or-subscribe math for developers. Compare a one-time purchase
against a subscription in cost per use, find the break-even point, and
get a plain verdict for the usage level you actually expect.

Pure Elixir, zero dependencies.

## Use

```elixir
# a one-time purchase: $399 logic analyzer, 60 uses over its life
buy = CostPerUse.buy_once("logic analyzer", 399.0, 60)
buy.per_use
#=> 6.65

# a subscription: $19/mo cloud scope, 4 uses a month
sub = CostPerUse.subscribe("cloud scope", 19.0, 4)
sub.per_use
#=> 4.75

# head-to-head at the usage you actually expect (24 uses)
v = CostPerUse.verdict(buy_once: {399.0, 60}, subscribe: {19.0, 4}, expected_uses: 24)
v.cheaper
#=> :subscription
v.savings
#=> 285.0

# how many months until the subscription passes the one-time price
CostPerUse.break_even_months(19.0, 399.0)
#=> 21.0
```

`verdict/1` returns per-use costs on both sides, the break-even use
count (uses at which cumulative subscription spend passes the one-time
price), total costs at your expected usage, the cheaper option, and the
gap in dollars.

## Installation

```elixir
{:cost_per_use, "~> 1.0"}
```

Published to hex.pm. Source on GitHub.
