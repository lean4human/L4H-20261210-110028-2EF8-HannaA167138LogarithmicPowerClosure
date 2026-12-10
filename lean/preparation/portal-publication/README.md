# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s logarithmic integer-series power closure conjecture (OEIS A167138)

## Original statement

    Suppose $F_L(x)\in\mathbb{Z}[[x]]$. Does the same integrality hold after raising each value of $L$ to the same positive integer power? That is, does every integer $m>0$ satisfy
    $$
    F_{L^m}(x)=\sum_{n\ge 0}L(n)^m\frac{\bigl(\log(1+x)\bigr)^n}{n!}
    \in\mathbb{Z}[[x]].
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A167138. A167138, COMMENTS, the sole comment beginning “Conjecture: For all integers m > 0”.

## Definitions and assumptions

    Let $K$ be any field of characteristic zero and let $L\colon\mathbb{N}\to K$ be any sequence, indexed from zero. In the formal power series ring $K[[x]]$, set
    $$
    F_L(x)=\sum_{n\ge 0}L(n)\frac{\bigl(\log(1+x)\bigr)^n}{n!}
    $$
    using the formal series $\log(1+x)=\sum_{j\ge1}(-1)^{j-1}x^j/j$. Here $\mathbb{Z}[[x]]$ is identified with its image in $K[[x]]$ under coefficientwise integer casting, including the coefficient of degree zero.
