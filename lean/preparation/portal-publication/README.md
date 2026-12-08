# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s interval edge-coloring equality question at order 15

## Original statement

    For an interval-colorable graph $G$, write $W(G)$ for its largest attainable span, and put
    $$M(n)=\max_{\lvert V(G)\rvert=n}W(G),$$
    where the maximum ranges over all interval-colorable graphs under the stated assumptions. Lin's Takagi bound is defined by
    $$T(x)=\sum_{j=0}^{\infty}2^{-j}\operatorname{dist}(2^jx,\mathbb{Z}),\qquad
    D(n)=\lceil nT(1/n)\rceil,\qquad W^*(n)=2n-2-D(n).$$
    Lemma 3.6 gives $D(15)=5$, so $W^*(15)=23$.
    Is the upper bound attained at order $15$?
    $$M(15)=W^*(15).$$

## Source or original work

    Yu-Chia Lin, arXiv:2612.05310v1 (3 December 2026), §11, concluding perspective, printed p. 31. Finite instance n=15 of the odd-order equality question. Definitions in §1, Theorems 1.1–1.2 and Lemma 3.6.

## Definitions and assumptions

    - Graphs are finite, undirected and simple, with at least one edge. For the question the entire vertex set has exactly $15$ vertices. Disconnected graphs and isolated vertices are allowed.
    - An interval $w$-coloring has positive integer span $w$ and assigns one color from $\{1,\ldots,w\}$ to every edge. Every color in this set occurs somewhere in the graph.
    - Edges incident with the same vertex have distinct colors. For each nonisolated vertex $v$, its incident color set is exactly $\{a_v,a_v+1,\ldots,b_v\}$ for some integers $1\le a_v\le b_v\le w$. The incident color set of an isolated vertex is empty.
