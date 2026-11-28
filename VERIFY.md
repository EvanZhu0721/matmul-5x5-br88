# Verification

From the repository root, run the exact checker with Python and SymPy.

```sh
python -m pip install sympy==1.13.3
python -B verify.py 88.json
```

A successful run exits with code 0 and prints the following.

```text
PASS R=88 d=6 tensor entries=15625 checked coefficients=109375
```

The three matrices `U`, `V`, and `W` in [88.json](88.json) each have 88 rows and 25 columns. Each row encodes one product of a linear form in the entries of the left input and a linear form in the entries of the right input, together with its output weights. Entries of both inputs and the output use row-major order. Polynomial coefficients are stored in ascending powers of $\varepsilon$, with an empty array for zero.

The verifier checks all $25^3$ tensor entries over $\mathbb{Q}$. The coefficients of degrees 0 through 5 vanish, and the coefficient of degree 6 equals the standard matrix multiplication tensor.

## Construction

Four disjoint blocks cover 39, 29, 27, and 27 scalar product terms using 26, 20, 19, and 20 products respectively. Three single products cover the remaining terms. The 19-product block comes from restricting a 26-product block and merging two products that share two factors. The construction uses the [Sédoglavic–Smirnov scheme](https://arxiv.org/abs/2101.12568) and [Smirnov’s 20-product scheme for the three-by-three block](https://github.com/arbenson/fast-matmul/blob/132358be7a6a/codegen/algorithms/smirnov333-20-182-approx).

## Source notices

The coefficient data in `88.json` adapt *The Tensor Rank of 5×5 Matrices Multiplication is Bounded by 98 and Its Border Rank by 89* by Alexandre Sédoglavic and Alexey V. Smirnov. The source formulas were corrected, restricted, relabeled and recombined as described above. The adapted coefficient data are shared under the same [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/).

The coefficient table for the three-by-three block was distributed by the Benson–Ballard fast-matmul repository with the following notice.

Copyright (c) 2014, Sandia Corporation.
All rights reserved.

Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
