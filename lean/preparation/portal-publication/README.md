# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact independent domination number for mixed multiplicative weights

## Original statement

    Determine the weighted independent domination number $i(\mathfrak{T}_k[w])$ for the mixed multiplicative weights in the assumptions.
    
    Let $L=\{j\in U:t_j<1\}$ and $H=U\setminus L$. Write $t_B=\prod_{j\in B}t_j$, with $t_\varnothing=1$. Establish the closed form
    $$
    i(\mathfrak{T}_k[w]) =
    \frac{c}{2}\left(\prod_{j\in H}(1+t_j)\right)
    \sum_{B\subseteq L}\min\{t_B,t_{L\setminus B}\}
    - c\,t_U.
    $$
    Prove that the displayed value is attained by a maximal intersecting family and is a lower bound for the weight of every maximal intersecting family.

## Source or original work

    Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, arXiv:2611.08022v1, 5 November 2026. Section Seven, Problem Seven dot Two. Definition Two dot Two gives the type graph, and Section Four defines the objective for positive real weights.

## Definitions and assumptions

    Let $k\ge 2$ be an integer and $U=[k]=\{1,\ldots,k\}$. Let $\mathcal{P}_k$ be the set of nonempty proper subsets of $U$. The type graph $\mathfrak{T}_k$ has vertex set $\mathcal{P}_k$ and joins two types when they are disjoint.
    
    Let $c,t_1,\ldots,t_k$ be positive real numbers. Assume that $t_a<1<t_b$ for some $a,b\in U$. The other factors may equal $1$. Give each type $A$ the weight $w(A)=c\prod_{j\in A}t_j$.
    
    A family $\mathcal{F}\subseteq\mathcal{P}_k$ is intersecting if every two members meet, and maximal intersecting if it is maximal by inclusion among such families. For these real weights, $i(\mathfrak{T}_k[w])$ is the minimum of $\sum_{A\in\mathcal{F}}w(A)$ over maximal intersecting families.
