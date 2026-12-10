# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Recurrence conjecture for sums of integers with equal paired binary runs (OEIS A386705)

## Original statement

    For each positive integer $n$, let $S_n$ be the set of positive even integers with exactly $2n$ binary digits such that each maximal run of zeros has the same length as the maximal run of ones immediately preceding it. Let $a(n)$ be the sum of the integers in $S_n$, each counted once.
    
    The conjecture states that
    
    $$a(1)=2,\qquad a(2)=22,\qquad a(3)=192.$$
    
    and that for every integer $n\ge 4$,
    
    $$a(n)=12a(n-1)-36a(n-2)+32a(n-3).$$

## Source or original work

    Paolo Xausa, The On-Line Encyclopedia of Integer Sequences, A386705 (entry dated August 28, 2025). A386705, FORMULA (%F), the line beginning “Empirical”. NAME (%N) defines the sum and OFFSET (%O) gives the starting index 1.

## Definitions and assumptions

    Use the binary expansion without leading zeros. A run is a maximal contiguous block of identical digits. The sums and the recurrence are evaluated in $\mathbb{Z}$.
