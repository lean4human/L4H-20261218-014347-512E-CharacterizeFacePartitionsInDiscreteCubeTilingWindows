# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which families of face partitions arise in a discrete cube tiling window?

## Original statement

    A set of origins $T\subseteq\mathbb{Z}^d$ defines a discrete cube tiling when each lattice point belongs to exactly one translate $K_d+t$ with $t\in T$. Write $\Pi_a^T=\{F_y:y\in\{-1,0,1\}^d,\ a-y\in T\}$ for the block seen from $a\in\mathbb{Z}^d$. Show that there exist a discrete cube tiling with origins $T$ and a shift $z\in\mathbb{Z}^d$ with
    $$\mathcal Q=\{\Pi_{z+b}^T:b\in K_d\}$$
    if and only if there is a bijection $P:K_d\to\mathcal Q$ such that for all $b,c\in K_d$ and $y,w\in\{-1,0,1\}^d$,
    $$b-y=c-w\ \Longrightarrow\ \bigl(F_y\in P(b)\ \Longleftrightarrow\ F_w\in P(c)\bigr).$$

## Source or original work

    Jarosław Grytczuk, Andrzej P. Kisielewicz, and Krzysztof Przesławski, Cube Tilings, Partition Counters, and the Calkin–Wilf and Kepler Trees, arXiv 2611.12239 v1, 9 November 2026, Question 10.1, first sentence.

## Definitions and assumptions

    Let $d\in\mathbb{N}$ and $K_d=\{0,1\}^d\subseteq\mathbb{Z}^d$. For each $y\in\{-1,0,1\}^d$, define the signed face $F_y=\{u\in K_d:u+y\in K_d\}$. Let $\mathscr{K}_d$ be the set of these faces. Let $\mathcal Q$ be an unordered set of blocks $B\subseteq\mathscr{K}_d$, each of which partitions $K_d$. Thus each vertex of $K_d$ belongs to exactly one face in each block.
