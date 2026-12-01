defmodule CostPerUse do
  @moduledoc """
  Buy-once-or-subscribe math for developers.

  Two helpers answer the question every tools page dodges: is the
  subscription actually cheaper than the one-time license, given how
  often you will really use it?

      iex> buy = CostPerUse.buy_once("logic analyzer", 399.0, 60)
      iex> buy.per_use
      6.65

      iex> sub = CostPerUse.subscribe("cloud scope", 19.0, 4)
      iex> sub.per_use
      4.75

      iex> v = CostPerUse.verdict(buy_once: {399.0, 60}, subscribe: {19.0, 4}, expected_uses: 24)
      iex> v.cheaper
      :subscription

  Nothing here is stored anywhere: plain structs in, plain structs out,
  no dependencies.
  """

  alias CostPerUse.Purchase

  @doc "Model a one-time purchase: `buy_once(name, price, expected_uses)`."
  defdelegate buy_once(name, price, uses), to: Purchase

  @doc "Model a subscription: `subscribe(name, price_per_month, uses_per_month)`."
  defdelegate subscribe(name, monthly_price, uses_per_month), to: Purchase

  @doc """
  Break-even months for a subscription vs a one-time price.

      iex> CostPerUse.break_even_months(19.0, 399.0)
      21.0

  Returns the number of monthly payments at which cumulative subscription
  cost passes the one-time price. Returns 0.0 when the monthly price is
  not positive (nothing to amortize).
  """
  @spec break_even_months(number(), number()) :: float()
  def break_even_months(monthly_price, buy_price)
      when is_number(monthly_price) and is_number(buy_price) and monthly_price > 0 do
    buy_price / monthly_price
  end

  def break_even_months(_monthly_price, _buy_price), do: 0.0

  @doc """
  Head-to-head verdict at an expected usage level.

      CostPerUse.verdict(buy_once: {price, total_uses}, subscribe: {monthly, uses_per_month}, expected_uses: n)

  Returns a `CostPerUse.Verdict` with `:cheaper` (`:buy_once` or
  `:subscription`), the break-even use count, per-use costs on both
  sides, and the dollar gap at your expected usage.
  """
  @spec verdict(keyword()) :: CostPerUse.Verdict.t()
  def verdict(buy_once: {buy_price, total_uses}, subscribe: {monthly, uses_per_month}, expected_uses: expected)
      when is_number(buy_price) and buy_price > 0 and is_number(monthly) and monthly > 0 and
             is_number(total_uses) and total_uses > 0 and is_number(uses_per_month) and uses_per_month > 0 and
             is_number(expected) and expected > 0 do
    months = expected / uses_per_month
    sub_cost = months * monthly
    sub_per_use = monthly / uses_per_month
    break_even = buy_price * uses_per_month / monthly

    %CostPerUse.Verdict{
      expected_uses: expected,
      buy_per_use: money(buy_price / total_uses),
      sub_per_use: money(sub_per_use),
      break_even_uses: round2(break_even),
      buy_total_cost: money(buy_price),
      sub_total_cost: money(sub_cost),
      cheaper: if(buy_price <= sub_cost, do: :buy_once, else: :subscription),
      savings: money(abs(buy_price - sub_cost))
    }
  end

  defp money(v), do: Float.round(v * 1.0, 2)
  defp round2(v), do: Float.round(v * 1.0, 1)
end
