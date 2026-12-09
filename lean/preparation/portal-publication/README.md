# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sobolewski–Ulas Question 4.15 on 2-automaticity of binary digit-sum Hankel determinants modulo powers of two

## Original statement

    Let $s(j)$ be the number of ones in the binary expansion of $j$. For $m\ge 1$, define the Hankel determinant
    $$
    H(m,1)=\det\bigl[s(i+j)\bigr]_{0\le i,j<m}.
    $$
    For every positive integer $k$, is the sequence $a_k(n)=H(n+1,1)\bmod 2^k$, indexed by $n\ge 0$, 2-automatic?
    
    Equivalently, is its 2-kernel
    $$
    \bigl\{(a_k(2^e n+r))_{n\ge 0}\mid e\ge 0,\ 0\le r<2^e\bigr\}
    $$
    finite for every $k\ge 1$?

## Source or original work

    Bartosz Sobolewski and Maciej Ulas, Hankel determinants of weighted binary sums of digits, arXiv:2607.09376v1 (10 July 2026), DOI 10.48550/arXiv.2607.09376. §4.6, Question 4.15, p. 25, with experimental evidence on p. 26.

## Definitions and assumptions

    The indices $e,r,j,n$ are nonnegative integers and $k,m$ are positive integers. Take the determinant over $\mathbb Z$ and use residues in $\{0,\ldots,2^k-1\}$.
