defmodule CostPerUseTest do
  use ExUnit.Case, async: true

  doctest CostPerUse

  test "buy_once computes per use" do
    b = CostPerUse.buy_once("logic analyzer", 399.0, 60)
    assert b.per_use == 6.65
    assert b.kind == :buy_once
  end

  test "subscribe computes per use" do
    s = CostPerUse.subscribe("cloud scope", 19.0, 4)
    assert s.per_use == 4.75
    assert s.kind == :subscription
  end

  test "break even months" do
    assert CostPerUse.break_even_months(19.0, 399.0) == 21.0
    assert CostPerUse.break_even_months(0, 399.0) == 0.0
  end

  test "verdict favors subscription at low usage" do
    v =
      CostPerUse.verdict(
        buy_once: {399.0, 60},
        subscribe: {19.0, 4},
        expected_uses: 24
      )

    assert v.cheaper == :subscription
    assert v.sub_total_cost == 114.0
    assert v.break_even_uses == 84.0
    assert v.savings == 285.0
  end

  test "verdict favors buy_once past break-even" do
    v =
      CostPerUse.verdict(
        buy_once: {399.0, 600},
        subscribe: {19.0, 4},
        expected_uses: 400
      )

    assert v.cheaper == :buy_once
  end

  test "verdict rejects bad input" do
    assert_raise FunctionClauseError, fn ->
      CostPerUse.verdict(buy_once: {-1, 10}, subscribe: {19.0, 4}, expected_uses: 5)
    end
  end
end
