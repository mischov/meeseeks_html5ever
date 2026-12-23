defmodule MeeseeksHtml5ever.Mixfile do
  use Mix.Project

  @description "Meeseeks-specific NIF binding of html5ever using Rustler"
  @source_url "https://github.com/mischov/meeseeks_html5ever"
  @version "0.16.0"

  def project do
    [
      app: :meeseeks_html5ever,
      version: @version,
      elixir: "~> 1.18",
      deps: deps(),

      # Hex
      description: @description,
      package: package(),

      # HexDocs
      name: "MeeseeksHtml5ever",
      docs: docs()
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:rustler_precompiled, "~> 0.8.2 or ~> 0.9.0 or ~> 0.10.0"},

      # Optional
      {:rustler, ">= 0.0.0", optional: true},

      # Docs
      {:ex_doc, "~> 0.40.0", only: :docs, runtime: false}
    ]
  end

  defp docs do
    [
      main: "MeeseeksHtml5ever",
      source_url: @source_url,
      source_ref: "v#{@version}",
      extras: ["CHANGELOG.md"],
      skip_undefined_reference_warnings_on: ["CHANGELOG.md"]
    ]
  end

  defp package do
    [
      maintainers: ["Mischov"],
      licenses: ["MIT", "Apache-2.0"],
      files: [
        "lib",
        "native",
        "checksum-*.exs",
        "priv/.gitkeep",
        "mix.exs",
        "README.md",
        "CHANGELOG.md",
        "LICENSE-MIT",
        "LICENSE-APACHE"
      ],
      links: %{"GitHub" => @source_url}
    ]
  end
end
