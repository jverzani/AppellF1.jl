# AppellF1

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://jverzani.github.io/AppellF1.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://jverzani.github.io/AppellF1.jl/dev/)
[![Build Status](https://github.com/jverzani/AppellF1.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/jverzani/AppellF1.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/jverzani/AppellF1.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/jverzani/AppellF1.jl)


An MIT-licensed implementation of Appell's first hypergeometric function, `appellf1`.

Examples

```julia
using AppellF1

# Inside the convergence disk (|x| < 1, |y| < 1)
appellf1(0.3, 1.2, -0.7, 2.5, -0.2, 0.1) # 0.9655566246772705


# Outside the convergence disk using ray continuation (x = -3, y = 1/2)
appellf1(0.3, 1.2, -0.7, 2.5, -3.0, 0.5) # 0.7633175452538318

# Complex values
# Complex parameters a = 1, b₁ = 2 + i, b₂ = 3/2 - i/2, c = 1
a, b1, b2 = complex(1.0), complex(2.0, 1.0), complex(1.5, -0.5)
c = complex(1.0)
x, y = -0.19, 0.19
appellf1(a, b1, b2, c, x, y)  # 0.9311348272012144 - 0.2670602292804044im

# BigFloat arguments automatically inherit the active precision
setprecision(BigFloat, 256) do

    a = big(3) / 10
    b1 = big(6) / 5
    b2 = -big(7) / 10
    c = big(5) / 2
    x = -big(3)
    y = big(1) / 2

    val_big = appellf1(a, b1, b2, c, x, y)  # 0.7633175452538313786392⋯
end
```

## Provenance and Clean-Room Implementation Statement

`AppellF1.jl` is an original, clean-room implementation of Appell's first hypergeometric function $F_1(a; b_1, b_2; c; x, y)$ written for Julia and released under the **MIT License**.

### Clean-Room Development Process

To ensure unambiguous MIT licensing compatibility, this package was developed from first principles using published mathematical formulas and permissive reference tools:

* **No GPL/Copyleft Code Consulted:** None of the source files in this repository are derived from, translated from, or modeled on existing GPL-licensed implementations—specifically excluding the CPC Program Library Fortran code `f1` (`ADSJ_v1_0`), the R package `appell`, and any prior GPL-licensed Julia ports.
* **Independent Derivation:** The third-order linear ordinary differential equation along a ray, polynomial recurrence relations, Taylor series analytic continuation solver, and arbitrary-precision Stirling $\Gamma(z)$ implementation were derived independently from standard mathematical literature.

### Mathematical References

The algorithms implemented in `src/` are based on the following public mathematical sources:

1. **NIST Digital Library of Mathematical Functions (DLMF), Chapter 16 (§16.13–§16.16):**
   * Series definitions, partial differential equation systems for Appell's $F_1$, special parameter/variable reductions, and boundary transformations to Gauss's ${}_2F_1$ function.
2. **F. D. Colavecchia, G. Gasaneo, and J. E. Miraglia**, *"Numerical evaluation of Appell's $F_1$ hypergeometric function"*, *Computer Physics Communications* **138** (2001), 29–43:
   * Methodological approach for evaluating $F_1$ via analytic continuation of the third-order linear ODE along a ray $(zx, zy)$.
3. **Standard Numerical Analysis Literature:**
   * Reflection formula, upward recurrence, and Stirling's asymptotic expansion with exact Bernoulli numbers (computed via the Akiyama–Tanigawa algorithm) for complex arbitrary-precision $\Gamma(z)$ in `src/gamma.jl`.
   * Local Taylor series recurrence expansion for linear ODEs with polynomial coefficients in `src/taylor_ode.jl`.

### Reference Values & Test Dependencies

* **`test/refvalues.jl`:** Reference test values were generated independently at 70 decimal digits using `mpmath.appellf1` (`mpmath` is licensed under the **BSD 3-Clause License**). No `mpmath` source code is included in the `AppellF1.jl` package runtime.
* **`test/test_parts.jl`:** Uses `SpecialFunctions.jl` (**MIT License**) solely within the test suite to cross-check values of $\Gamma(z)$.
