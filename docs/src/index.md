```@meta
CurrentModule = AppellF1
```

# AppellF1.jl

`AppellF1.jl` evaluates Appell's first hypergeometric function of two variables,

```math
F_1(a; b_1, b_2; c; x, y)
  = \sum_{m=0}^\infty \sum_{n=0}^\infty
    \frac{(a)_{m+n} (b_1)_m (b_2)_n}{(c)_{m+n}\, m!\, n!} x^m y^n ,
  \qquad |x| < 1,\ |y| < 1,
```

where ``(q)_k`` is the rising factorial (Pochhammer symbol). See
[DLMF §16.13](https://dlmf.nist.gov/16.13) for the definition and
[§16.14–16.16](https://dlmf.nist.gov/16.14) for its PDE system and transformations.

The package is MIT licensed and has no runtime dependencies.

## Installation

```julia
using Pkg
Pkg.add(url = "https://github.com/jverzani/AppellF1.jl")
```

## Usage

The package exports one function, [`appellf1`](@ref):

```jldoctest
julia> using AppellF1

julia> v = appellf1(0.3, 1.2, -0.7, 2.5, -0.2, 0.1);

julia> isapprox(v, 0.96555662467727071789; rtol = 1e-14)
true
```

The result has the floating-point type of the arguments. Integer and rational
arguments are promoted to `Float64`. `BigFloat` arguments are computed at the
current `precision`:

```julia
julia> setprecision(BigFloat, 256) do
           appellf1(big(3)/10, big(6)/5, -big(7)/10, big(5)/2, -big(1)/5, big(1)/10)
       end
0.9655566246772707178908157816382253403678362395251968396954399001944209377760969
```

Complex arguments give a `Complex` result, on the principal branch:

```julia
julia> appellf1(1.0, 2.0 + 1.0im, 1.5 - 0.5im, 1.0, 0.3, 0.2)
2.7668839782811263 + 0.6920870279907338im
```

## Domain

* For real parameters, ``x > 1`` or ``y > 1`` is on a branch cut, so `appellf1`
  throws a `DomainError`. Pass a complex argument to get a value there. On the cut
  (real ``x > 1`` given as a complex number), the result is the limit from below,
  ``F_1(\dots; x - i0, y)``. This is the side `log(one(x) - x)` takes for
  `x = complex(1.5)`. The sign of a zero imaginary part is ignored. (Beware that
  `1 - x`, with an integer `1`, gives `-0.5 - 0.0im` and so the other side.)
* ``c`` equal to a nonpositive integer is a pole, and throws a `DomainError`
  (unless the series stops before it).
* At ``x = 1`` (or ``y = 1``) the function is finite only when
  ``\operatorname{Re}(c - a - b_1) > 0`` (or ``\operatorname{Re}(c - a - b_2) > 0``).

## Method

* **Special cases.** These are handled in closed form or as a finite sum:
  ``x = y = 0``; ``a = 0``; ``a = c``, where
  ``F_1 = (1-x)^{-b_1}(1-y)^{-b_2}``; nonpositive integer ``a``, or nonpositive
  integer ``b_1`` and ``b_2`` together (polynomials); and the reductions to Gauss's
  ``{}_2F_1`` when ``x = y``, ``x = 0`` or ``y = 0``.
* **Unit arguments.** ``x = 1`` or ``y = 1`` reduces to a ratio of gamma functions
  times ``{}_2F_1``. The gamma function for complex arguments in any precision is
  computed by the package itself.
* **General case.** For ``\max(|x|,|y|) \le 3/4``, the double series is summed
  directly. Further out, ``w(t) = F_1(a; b_1, b_2; c; tx, ty)`` satisfies a
  third-order linear ODE in ``t`` with polynomial coefficients. Its value and first
  two derivatives at a small ``t_0`` come from the series. A Taylor-series
  integrator then continues it to ``t = 1``. On a branch cut, the path in ``t``
  passes below the singular points ``1/x`` and ``1/y``. Every tolerance is relative to
  `eps(T)`, so `BigFloat` results are accurate to the working precision.

## Provenance

This implementation is written from the published mathematics: DLMF §16.13–16.16
and F. D. Colavecchia, G. Gasaneo, J. E. Miraglia, *Numerical evaluation of Appell's
F1 hypergeometric function*, Comput. Phys. Commun. **138** (2001) 29–43. It does not
derive from any GPL-licensed implementation. The test reference values were computed
with [mpmath](https://mpmath.org) (BSD-3) at 70 digits.
