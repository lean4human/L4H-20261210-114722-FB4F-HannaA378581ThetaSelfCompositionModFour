# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A378581 conjecture on theta self-composition coefficients modulo 4

## Original statement

    Show that the defining equation has a solution. For every such solution and every positive integer $n$, prove that $a(n)$ is congruent to $2$ modulo $4$ exactly when $n$ is a perfect square, and to $0$ modulo $4$ exactly when $n$ is not a perfect square.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A378581 (entry dated 8 January 2025), COMMENTS, first paragraph.

## Definitions and assumptions

    Work over $\mathbb{Z}[[x]]$ with $A(x)=\sum_{n\ge 0}a(n)x^n$ and $A(0)=1$. Use formal composition in the defining equation $$A\bigl(xA(x)\bigr)=\theta_3(x)=1+2\sum_{k\ge1}x^{k^2}.$$ The inner series $xA(x)$ has zero constant term. The sequence starts at $n=0$.
