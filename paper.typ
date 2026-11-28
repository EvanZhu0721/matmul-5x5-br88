#set document(title: "R̲(⟨5,5,5⟩) ≤ 88", author: ("Astra", "Yifan Zhu"))
#set page(paper: "a4", margin: (x: 27mm, top: 23mm, bottom: 23mm), numbering: "1")
#set text(font: "Libertinus Serif", size: 12pt, lang: "en")
#set par(justify: true, leading: 0.68em, spacing: 0.95em)
#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 1): set block(above: 1.25em, below: 0.6em)
#let cert = "https://github.com/EvanZhu0721/5x5-matmul-border-rank-88/tree/e699f898efb845bb6609ce73fee3cfc4c5f05fa1"
#let ref-link(url, body) = link(url, text(fill: rgb("#214f70"), body))
#let tags(s) = text(font: "DejaVu Sans Mono", size: 9.7pt, s)
#let tensor = $⊗$

#align(center, text(size: 21pt)[$underline(R)(⟨5, 5, 5⟩) ≤ 88$])
#align(center)[Astra & Yifan Zhu]
#v(0.45em)

*Abstract.* We give an explicit degeneration of the $5 times 5$ matrix multiplication
tensor over $QQ$ using 88 bilinear products, improving the bound of 89 due to
Sedoglavic and Smirnov. The construction restricts a 26-product formula in two
ways. In one restriction, two summands share a right input and an output
direction through degree six. Combining them leaves 19 products for 27 terms.
Four blocks and three individual products cover all 125 terms of the tensor.
We give their coefficients and verify the identity by exact polynomial arithmetic.

= The bound

Write $a_(i k)$ and $b_(k j)$ for the coordinate functionals of the two input
matrices and $e_(i j)$ for the output matrix units. Their multiplication tensor is
$ T = sum_(i,k,j=1)^5 a_(i k) tensor b_(k j) tensor e_(i j). $
Sedoglavic and Smirnov gave a degeneration with 89 products by completing a
partial matrix multiplication tensor with two rectangular blocks \[1, §4.2\].

*Theorem.* The border rank of $T$ over $QQ$ is at most 88. There exist three
matrices $U,V,W$ of size #box[$88 times 25$] over $ZZ[epsilon]$, with scalar
coefficients in $\{0, plus.minus 1, plus.minus 2\}$, whose rows satisfy
$ sum_(r=1)^88 U_r (epsilon) tensor V_r (epsilon) tensor W_r (epsilon)
   equiv epsilon^6 T quad (mod epsilon^7). $
Each row uses one multiplication of a linear form in the first input by a
linear form in the second. Dividing by $epsilon^6$ gives a family of tensors
of rank at most 88 for $epsilon != 0$ with limit $T$ at zero.

= Two restrictions of a 26-product formula

Our starting block, $A$, covers 39 of the triples $(i,k,j)$ with 26 products.
It comes from a reconstruction of the 55-product partial formula in \[1, Eq. (52)\]. To restrict a block,
delete specified coordinates from its factors, then project each factor onto
the coordinates that occur in the surviving triples. Both maps preserve the
polynomial identity on that support.

Use the coordinates of rows 1–26 in the public certificate. Deleting $e_(1 5)$
and $b_(5 4)$ gives block $B$ with 29 triples and 20 surviving products.
Deleting $b_(4 5)$, $a_(2 5)$ and $a_(1 5)$ from a fresh copy of $A$ gives
27 triples and again leaves 20 products. Row 25 still contains $epsilon^3 b_(5 5)$
in its right input, but its left input is divisible by $epsilon^6$. Thus modulo
$epsilon^7$, rows 24 and 25 share the right input $b_(5 4)$ and output direction $e_(1 5)$.
Their sum is
$ [epsilon^3 (a_(3 5) + a_(4 5) + a_(5 5))
   - epsilon^6 (a_(1 1) + a_(1 2) - a_(1 3))] tensor b_(5 4) tensor e_(1 5). $
This uses a single product, giving block $C$ with 19 products.

#pagebreak()
= Packing and verification

To place $B$ and $C$, write each permutation by its five images in order.
For $B$, send $(i,k,j)$ to $(p(k),q(j),r(i))$ with $(p,q,r)$ given by
`(13425, 12354, 52134)`. For $C$, send $(i,k,j)$ to $(p(k),q(i),r(j))$
using `(13452, 45123, 13542)`. These permutations of the three indices
induce relabelings of the tensor factors and their coordinates.

Block $D$ uses Smirnov’s 20-product formula for the full $3 times 3$
multiplication tensor \[2, Table 6\] on $i in \{1,3,4\}$, $k in \{1,2,3\}$,
$j in \{1,3,4\}$. The four supports now occupy 122 distinct triples.
At row $i$ and column $k$ of the table, the five letters give the blocks
for $j=1,2,3,4,5$ in order.

#align(center, table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center, stroke: none, inset: (x: 5pt, y: 3.7pt),
  table.hline(stroke: 0.7pt),
  [$i$], [$k=1$], [$k=2$], [$k=3$], [$k=4$], [$k=5$],
  table.hline(stroke: 0.4pt),
  [1], tags("DCDDA"), tags("DCDDA"), tags("DCDDA"), tags("BCBBA"), tags("sssAA"),
  [2], tags("CCCCC"), tags("CCCCC"), tags("CCCCC"), tags("BBBBA"), tags("AAAAA"),
  [3], tags("DCDDA"), tags("DCDDA"), tags("DCDDA"), tags("BCBBA"), tags("AAAAA"),
  [4], tags("DCDDA"), tags("DCDDA"), tags("DCDDA"), tags("BCBBA"), tags("AAAAA"),
  [5], tags("BBBBA"), tags("BBBBA"), tags("BBBBA"), tags("BBBBA"), tags("AAAAA"),
  table.hline(stroke: 0.7pt),
))

The three entries marked #tags("s") are the individual products
$a_(1 5)b_(5 j)$ contributing to $e_(1 j)$ for $j=1,2,3$. The table contains
39, 29, 27 and 27 occurrences of $A,B,C,D$, respectively. The total cost is
$ 26 + 20 + 19 + 20 + 3 = 88. $

*Proof of the theorem.* The #ref-link(cert.replace("/tree/", "/blob/") + "/88.json")[coefficient certificate] lists the
rows of $A,D,C,B$ in the ranges 1–26, 27–46, 47–65 and 66–85, followed by
the three individual products. The 25 columns in each factor are in row-major
order. For every triple of column indices $p,q,t$, expand the polynomial
$ F_(p q t) (epsilon) = sum_(r=1)^88 U_(r p) (epsilon) V_(r q) (epsilon) W_(r t) (epsilon). $
All coefficients through degree five vanish. In degree six the coefficient
is one precisely when $(p,q,t)$ indexes $(a_(i k), b_(k j), e_(i j))$ for
some $i,k,j$, and zero elsewhere. This proves the displayed congruence and
hence the bound. #h(0.12em)$square.stroked.small$

The archived checker reproduces all $7 dot 25^3 = 109375$ comparisons in exact
rational arithmetic. From the #ref-link(cert)[certificate repository], run
`python -B verify.py 88.json` with Python and SymPy.

= References

#set text(size: 10.2pt)
\[1\] A. Sedoglavic and A. V. Smirnov. The tensor rank of $5 times 5$ matrices
multiplication is bounded by 98 and its border rank by 89. _Proceedings of
ISSAC ’21_, 345–351 (2021). #ref-link("https://doi.org/10.1145/3452143.3465537")[doi:10.1145/3452143.3465537].
#ref-link("https://arxiv.org/html/2101.12568v2#S4.SS2")[Preprint, §4.2].

\[2\] A. V. Smirnov. The bilinear complexity and practical algorithms for matrix
multiplication. _Computational Mathematics and Mathematical Physics_ *53*,
1781–1795 (2013). #ref-link("https://doi.org/10.1134/S0965542513120129")[doi:10.1134/S0965542513120129].
