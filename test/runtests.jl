using AppellF1
using Test

@testset "AppellF1.jl" begin
    # Building blocks (Γ for complex arguments, Taylor-series ODE continuation).
    # test_parts.jl includes the source files directly, so give it its own module.
    @testset "building blocks" begin
        @eval module TestParts
        include(joinpath(@__DIR__, "test_parts.jl"))
        end
    end

    # Public API, checked against mpmath reference values.
    @testset "public API" begin
        include("appellf1_api_tests.jl")
    end
end
