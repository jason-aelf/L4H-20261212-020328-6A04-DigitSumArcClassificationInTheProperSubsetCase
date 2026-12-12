# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Phunphayap, Noppakaew and Pongsriiam’s Question Two on the exact set of outgoing digit-sum arcs

## Original statement

    Determine exactly which positive integers belong to $\operatorname{Out}(s_b,n)$ under the proper-subset hypothesis below. Give a criterion in terms of $b,n,u$ that decides membership for every positive integer $u$.
    
    To express the classification as a finite calculation, put $T=n\,s_b(n)$ and define
    $$A=\{b^{n+i}\bmod n: 0\le i<n\},\qquad
    R_0=\{0\},\qquad
    R_{j+1}=\{(r+a)\bmod n:r\in R_j,\ a\in A\}\quad(j\ge 0).$$
    Prove that for every integer $u>0$,
    $$u\in\operatorname{Out}(s_b,n)
    \quad\Longleftrightarrow\quad
    d\mid u\ \text{ and }\ \bigl(u\ge T\ \text{ or }\ 0\in R_u\bigr).$$
    Equivalently, determine the missing positive multiples of $d$ by testing $0\in R_u$ for each such multiple below $T$.

## Source or original work

    Phakhinkon Napp Phunphayap, Passawan Noppakaew and Prapanpong Pongsriiam. Directed graphs of integers with arcs determined by an arithmetic function. First arXiv version, March 2023. Section Three, Question Two, page ten.

## Definitions and assumptions

    Let $b\ge 2$ and $n\ge 1$ be integers, and let $s_b(N)$ be the sum of all base-$b$ digits of $N$, including the units digit. Put $d=\gcd(b-1,n)$ and let $\mathbb{Z}_{>0}$ denote the positive integers. Define
    $$\operatorname{Out}(s_b,n)=\{u\in\mathbb{Z}_{>0}:\exists N\in\mathbb{Z}_{>0},\ n\mid N\ \text{ and }\ s_b(N)=u\},\qquad
    M_d=\{u\in\mathbb{Z}_{>0}:d\mid u\}.$$
    Assume $d>1$ and $\operatorname{Out}(s_b,n)\subsetneq M_d$.
