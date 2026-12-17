# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are exceptions to the twice-the-endpoint bound finite for consecutive products?

## Original statement

    For each fixed pair of natural number lengths $k_1\ge k_2\ge 3$, are there only finitely many pairs of nonnegative integer offsets $(n_1,n_2)$ satisfying
    $$
    n_1+k_1\le n_2\le 2(n_1+k_1)
    $$
    for which the two products
    $$
    \prod_{i=1}^{k_1}(n_1+i)\qquad \prod_{j=1}^{k_2}(n_2+j)
    $$
    have the same set of prime divisors?

## Source or original work

    The Formal Conjectures Authors state the fixed-length finite-exception question in their Erdős Problem 931 entry. See FormalConjectures/ErdosProblems/931.lean, lines 45–55, Erdos931.erdos_931.variants.additional_condition, commit 9bc65daced6ad17f08f3fada894af359ce75c38b. Paul Erdős suggested the historical strict twice-the-endpoint bound in his 1976 paper, printed page 29, in the paragraph after equation (10).

## Definitions and assumptions

    Each prime divisor is counted once regardless of its exponent. The first offset $n_1$ may be zero. The blocks may be adjacent, with $n_2=n_1+k_1$. A pair at $n_2=2(n_1+k_1)$ counts as an exception whenever the prime divisor sets match.
    
    AlphaProof found the example $(n_1,n_2,k_1,k_2)=(0,13,10,3)$. The products $10!$ and $14\cdot 15\cdot 16$ both have prime divisor set $\{2,3,5,7\}$. This shows that the exceptional set for lengths $10$ and $3$ is nonempty.
