using Documenter

makedocs(
    build = joinpath(@__DIR__, "local" in ARGS ? "build_local" : "build"),
    modules = Module[],
    clean = false,
    format = Documenter.HTML(
        prettyurls = !("local" in ARGS),
        assets = ["assets/custom.css"],
        size_threshold = 1_000_000,
    ),
    sitename = "Understandan 👨🏻",
    authors = "WooKyoung Noh",
    pages = Any[
        "Home" => "index.md",
        "Perurbation Theory" => "PerurbationTheory.md",
        "Wave Function" => "WaveFunction.md",
    ],
)
