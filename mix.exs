defmodule CostPerUse.MixProject do
  use Mix.Project

  @version "1.0.0"
  @source_url "https://github.com/scrapertweeter3-prog/cost-per-use-ex"

  def project do
    [
      app: :cost_per_use,
      version: @version,
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      description: description()
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps, do: []

  defp description do
    "Buy-once-or-subscribe math for developers. Compare a one-time purchase " <>
      "against a subscription in cost per use, find the break-even point, and " <> 
      "get a plain verdict for the usage level you actually expect. Small, " <>
      "pure, zero deps - handy in Mix.install scratchpads."
  end

  defp package do
    [
      name: "cost_per_use",
      licenses: ["MIT"],
      links: %{
        "Website" => "https://poketdev.com",
        "GitHub" => @source_url
      }
    ]
  end
end
