# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bényi–Mansour–Ramírez Conjecture 3.1 on 210-avoiding weak ascent sequences and the semi-Baxter numbers

## Original statement

    For each integer $n\ge 0$, let $w_{210}(n)$ be the number of length-$n$ weak ascent sequences avoiding the pattern $210$. Prove that $w_{210}(n)$ is the $n$-th semi-Baxter number (OEIS A117106, indexed from $0$). Equivalently, prove that for every $n\ge 0$, $w_{210}(n)$ equals the number of permutations of $[n]=\{1,\ldots,n\}$ avoiding the vincular pattern $2\!-\!41\!-\!3$.

## Source or original work

    Beáta Bényi, Toufik Mansour and José L. Ramírez, Pattern Avoidance in Weak Ascent Sequences, Discrete Mathematics & Theoretical Computer Science 26(1), 2024. arXiv:2309.06518v4 (15 July 2024). DOI 10.46298/dmtcs.12273. §3, Conjecture 3.1, p. 15, and the following sentence giving the permutation interpretation of A117106.

## Definitions and assumptions

    A weak ascent sequence $x=(x_1,\ldots,x_n)$ has nonnegative integer entries. If $n>0$, then $x_1=0$, and for every $2\le i\le n$, $x_i\le 1+\operatorname{wasc}(x_1,\ldots,x_{i-1})$. Here $\operatorname{wasc}$ counts adjacent pairs whose first entry is at most their second entry. A $210$ occurrence consists of indices $1\le i<j<k\le n$ with $x_i>x_j>x_k$.
    
    A $2\!-\!41\!-\!3$ occurrence in a permutation $\pi$ consists of indices $1\le i<j<j+1<k\le n$ with $\pi_{j+1}<\pi_i<\pi_k<\pi_j$. A sequence or permutation avoids its pattern if it has no such occurrence. At $n=0$ the two classes each contain one empty object.
