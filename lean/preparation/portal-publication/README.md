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

## Source attribution

Authors: Kassie Archer, Robert P. Laudone

Location: Question 5.8 on page 19, with the definitions of pattern avoidance and the fundamental bijection on page 2 and the fixed-avoider counts and integer action on page 15.

Kassie Archer and Robert P. Laudone posed the general question. They reported recurring equalities among the counts and followed the question with two conjectures about particular comparisons.

Previous manuscript commit: `2d912576f6de6971b5d18f354eb23f934590ae80`

## 中文题面

给定模式 $\sigma\in S_3$，刻画满足下式的所有整数对 $(i,j)$。
$$
f_n^i(\sigma)=f_n^j(\sigma)\qquad\text{对每个整数 }n\ge 1.
$$
其中 $f_n^k(\sigma)$ 计数所有在单行记法中规避 $\sigma$ 且满足 $\theta^k(\pi)=\pi$ 的排列 $\pi\in S_n$。

Lean 目标要求给出可计算的判定准则。输入为模式与两个迭代次数，准则恰在这两个次数满足题意时返回真。
