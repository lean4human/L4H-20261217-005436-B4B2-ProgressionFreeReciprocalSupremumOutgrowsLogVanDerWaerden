# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the reciprocal sum supremum for progression-free sets outgrow the logarithm of the van der Waerden number?

## Original statement

    For each integer $k\ge 3$, let $f(k)$ be the supremum of $\sum_{n\in A} 1/n$ over all sets $A$ of positive integers containing no nonconstant $k$-term arithmetic progression. Does
    $$\lim_{k\to\infty}\frac{f(k)}{\log W(k)}=+\infty$$
    hold? Equivalently, for every real $M>0$, is there an integer $K\ge 3$ such that $f(k)>M\log W(k)$ for every integer $k\ge K$?

## Source or original work

    Paul Erdős and Ronald L. Graham, 1979, Section 2, printed pages 326–328. Erdős Problems 169, the ratio limit question.

## Definitions and assumptions

    A nonconstant progression has terms $a+id$ for $0\le i<k$, with positive integers $a$ and $d$. The two-color van der Waerden number $W(k)$ is the least positive integer $N$ such that every coloring of $\{1,\ldots,N\}$ with two available colors contains a monochromatic nonconstant $k$-term progression. Van der Waerden’s theorem guarantees that this least integer exists. Also $W(k)\ge k$ and its natural logarithm is positive. The reciprocal sum and supremum take values in $[0,+\infty]$. An infinite numerator divided by the positive finite denominator has value $+\infty$. Taking the supremum of sums over finite admissible sets also gives $f(k)$, because all summands are nonnegative.
