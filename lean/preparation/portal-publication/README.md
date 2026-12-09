# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The tripartite Corrádi–Hajnal theorem for all part sizes (Magyar–Martin)

## Original statement

    Can Magyar and Martin's Theorem 1.2 be strengthened to $N_0=1$? For every positive integer $N$, let $G=(V_1,V_2,V_3;E)$ be a balanced tripartite graph with $|V_i|=N$ for each $i$. Suppose every vertex has at least $\lceil 2N/3\rceil$ neighbors in each of the other two parts. Must $G$ have a triangle factor, or be isomorphic to $\Gamma_3(t)$ for some odd positive integer $t$ with $N=3t$?

## Source or original work

    Csaba Magyar and Ryan R. Martin, Tripartite Version of the Corrádi–Hajnal Theorem, arXiv:1605.06647v1 (21 May 2016), DOI 10.48550/arXiv.1605.06647. §5, opening question, printed and PDF p. 21, referring to Theorem 1.2 on p. 2.

## Definitions and assumptions

    The graph is finite, simple and undirected, with three independent parts. A triangle factor is a collection of $N$ pairwise vertex-disjoint triangles covering all $3N$ vertices.
    
    The exceptional graph $\Gamma_3(t)$ replaces each vertex $(i,j)$ of $\Gamma_3$, with $i,j\in\{1,2,3\}$, by an independent set of $t$ vertices. Between clusters $(i,j)$ and $(i',j')$, all possible edges are present exactly when
    
    $$i\ne i'\ \land\ \bigl[(j\ne j'\ \land\ (j=1\ \lor\ j'=1))\ \lor\ (j=j'\ \land\ j\in\{2,3\})\bigr].$$
