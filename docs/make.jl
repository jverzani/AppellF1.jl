using AppellF1
using Documenter

DocMeta.setdocmeta!(AppellF1, :DocTestSetup, :(using AppellF1); recursive=true)

makedocs(;
    modules=[AppellF1],
    authors="jverzani <jverzani@gmail.com> and contributors",
    sitename="AppellF1.jl",
    format=Documenter.HTML(;
        canonical="https://jverzani.github.io/AppellF1.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
        "Reference" => "api.md",
    ],
)

deploydocs(;
    repo="github.com/jverzani/AppellF1.jl",
    devbranch="main",
)
