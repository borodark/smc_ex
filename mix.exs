defmodule SMC.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/borodark/smc_ex"

  def project do
    [
      app: :smc_ex,
      version: @version,
      elixir: "~> 1.15",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description:
        "Sequential Monte Carlo methods for Elixir: particle filters, PMCMC, and Online SMC². Zero dependencies.",
      package: package(),
      docs: docs(),
      source_url: @source_url,
      homepage_url: "http://dataalienist.com"
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:ex_doc, "~> 0.34", only: :dev, runtime: false}
    ]
  end

  defp package do
    [
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "Website" => "http://dataalienist.com"
      },
      files: ~w(lib mix.exs README.md LICENSE CHANGELOG.md)
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: [
        "README.md",
        "notebooks/01_epidemic_tracking.livemd",
        "benchmark/RESULTS.md"
      ],
      groups_for_extras: [
        Notebooks: ~r/notebooks\//,
        Benchmarks: ~r/benchmark\//
      ],
      source_ref: "v#{@version}"
    ]
  end
end
