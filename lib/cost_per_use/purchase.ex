defmodule CostPerUse.Purchase do
  @moduledoc """
  Plain structs describing a one-time purchase or a subscription.
  """

  defstruct [:name, :kind, :price, :expected_uses, :per_use]

  @type t :: %__MODULE__{
          name: String.t(),
          kind: :buy_once | :subscription,
          price: number(),
          expected_uses: number(),
          per_use: float()
        }

  @doc "A one-time purchase spread over the uses you expect to get."
  @spec buy_once(String.t(), number(), number()) :: t()
  def buy_once(name, price, expected_uses)
      when is_binary(name) and is_number(price) and price > 0 and is_number(expected_uses) and
             expected_uses > 0 do
    %__MODULE__{
      name: name,
      kind: :buy_once,
      price: price,
      expected_uses: expected_uses,
      per_use: round2(price / expected_uses)
    }
  end

  @doc "A subscription priced monthly, with the uses you expect per month."
  @spec subscribe(String.t(), number(), number()) :: t()
  def subscribe(name, monthly_price, uses_per_month)
      when is_binary(name) and is_number(monthly_price) and monthly_price > 0 and
             is_number(uses_per_month) and uses_per_month > 0 do
    %__MODULE__{
      name: name,
      kind: :subscription,
      price: monthly_price,
      expected_uses: uses_per_month,
      per_use: round2(monthly_price / uses_per_month)
    }
  end

  defp round2(v), do: Float.round(v * 1.0, 2)
end
