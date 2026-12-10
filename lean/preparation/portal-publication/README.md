# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mi–Xu–Yang conjecture on the maximum sorting time of a partially restricted stack machine

## Original statement

    For $\pi\in S_n$, let $m_{s\circ t}(\pi)$ be the least nonnegative integer $j$ such that $(s\circ t)^j(\pi)=\operatorname{id}_n$. Mi, Xu, and Yang conjecture that for every integer $n\ge 3$,
    $$
    \max_{\pi\in S_n} m_{s\circ t}(\pi)=2n-5.
    $$

## Source or original work

    Jared Mi, Jeffrey Xu, and Jason Yang. Partially Restricted Stacks as Functions. Enumerative Combinatorics and Applications 5(3), Article S2R22, 2025. DOI 10.54550/ECA2025V5S3R22. See the first-hitting-time definition on page 6 and Conjecture 5.1 on page 7.

## Definitions and assumptions

    $S_n$ is the set of permutations of $\{1,\ldots,n\}$, and $\operatorname{id}_n=12\cdots n$. The zeroth iterate leaves the input unchanged.
    
    Both stack maps start with an empty stack and read the permutation from left to right. Push the next entry if the resulting stack satisfies the map's restriction when read from top to bottom. Otherwise, pop the top entry to the output and retry the same input entry. After the input is exhausted, pop the remaining entries to the output in order from the top.
    
    A word contains a pattern if it has a subsequence with the same relative order. West's map $s$ requires the stack to avoid the pattern $21$. The map $t=s_{(\{12,21\},1)}$ requires the stack to contain at most one of the two distinct patterns $12$ and $21$. Each application of $s\circ t$ applies $t$ first and then $s$.
    
    Theorem 5.1 in the paper guarantees that every permutation eventually reaches the identity. The printed conjecture leaves the lower limit on $n$ implicit. The range $n\ge3$ follows the adjacent Lemma 5.5, which gives permutations attaining $2n-5$ for every such $n$. The universal upper bound remained open in the paper.
