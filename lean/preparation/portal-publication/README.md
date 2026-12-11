# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality of fixed-avoider counts under the fundamental bijection

## Original statement

    For a given pattern $\sigma\in S_3$, characterize all pairs of integers $(i,j)$ for which
    $$
    f_n^i(\sigma)=f_n^j(\sigma)\qquad\text{for every integer }n\ge 1.
    $$
    Here $f_n^k(\sigma)$ counts the permutations $\pi\in S_n$ that avoid $\sigma$ in one-line notation and satisfy $\theta^k(\pi)=\pi$.
    
    The Lean target asks for a computable criterion that takes the pattern and the two iteration numbers as input and returns true exactly for the pairs in question.

## Source or original work

    Kassie Archer and Robert P. Laudone posed Question 5.8 in Section 5 on page 19 of Pattern avoidance and the fundamental bijection, arXiv version 1, posted on 8 July 2024.

## Definitions and assumptions

    Write $S_n$ for the permutations of $\{1,\ldots,n\}$. A permutation $\pi$ avoids $\sigma$ if there are no indices $1\le a_1<a_2<a_3\le n$ such that $\pi(a_r)<\pi(a_s)$ holds exactly when $\sigma(r)<\sigma(s)$ for every $r,s\in\{1,2,3\}$.
    
    The fundamental bijection $\theta$ writes each cycle of $\pi$ starting with its largest entry, orders the cycles by increasing largest entry, and removes the parentheses to obtain a new permutation in one-line notation. The zero iterate is the identity. Negative iterates use the inverse bijection, so $\theta^k$ and $\theta^{|k|}$ have the same fixed points for every integer $k$.
