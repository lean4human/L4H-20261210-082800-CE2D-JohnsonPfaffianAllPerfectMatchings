# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Johnson’s Conjecture 7.1 on Pfaffian bounds for all perfect matchings

## Original statement

    Let $n$ be a nonnegative even integer, let $x_1<\cdots<x_n$ be real numbers, and let $f:(0,\infty)\to(0,\infty)$ be nonincreasing and log-convex. Define the skew-symmetric matrix $A_f(x)$ by
    
    $$
    (A_f(x))_{ij} =
    \begin{cases}
    f(x_j-x_i), & i<j,\\
    0, & i=j,\\
    -f(x_i-x_j), & i>j.
    \end{cases}
    $$
    
    A perfect matching of $\{1,\ldots,n\}$ is a partition into unordered pairs. Write $w(M)$ for the weight of a matching $M$.
    
    $$
    w(M)=\prod_{\substack{\{i,j\}\in M\\ i<j}} f(x_j-x_i)
    $$
    
    Write $\operatorname{cr}(N)$ for the number of unordered pairs of edges in $N$ whose endpoints interleave (for example, $\{i,j\}$ and $\{k,\ell\}$ with $i<k<j<\ell$). With the indices in increasing order, the Pfaffian is the following sum over all perfect matchings $N$.
    
    $$
    \operatorname{Pf}(A_f(x))=\sum_N (-1)^{\operatorname{cr}(N)}w(N).
    $$
    
    The conjecture asserts that for every perfect matching $M$,
    
    $$
    w(M)\le \operatorname{Pf}(A_f(x)).
    $$
    
    For $n=0$, the empty matching has weight $1$ and the Pfaffian is $1$.

## Source or original work

    William Johnson, “Pfaffian Positivity for Convex Kernels and Optimal Matching Bounds”, arXiv:2610.24371v1 (17 October 2026). §7, “Further Directions”, Conjecture 7.1, printed and PDF p. 14.

## Definitions and assumptions

    The kernel is positive on the entire half-line $(0,\infty)$. It is nonincreasing there, and $t\mapsto\log f(t)$ is convex on the same domain. The coordinates are strictly increasing, so all distances used in the products are positive.
