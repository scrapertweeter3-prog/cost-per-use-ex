defmodule CostPerUse.Verdict do
  @moduledoc """
  Result of comparing a one-time purchase against a subscription at a
  given expected usage level. `savings` is how much the cheaper option
  saves over the comparison window.
  """

  defstruct [
    :expected_uses,
    :buy_per_use,
    :sub_per_use,
    :break_even_uses,
    :buy_total_cost,
    :sub_total_cost,
    :cheaper,
    :savings
  ]

  @type t :: %__MODULE__{
          expected_uses: number(),
          buy_per_use: float(),
          sub_per_use: float(),
          break_even_uses: float(),
          buy_total_cost: float(),
          sub_total_cost: float(),
          cheaper: :buy_once | :subscription,
          savings: float()
        }
end
