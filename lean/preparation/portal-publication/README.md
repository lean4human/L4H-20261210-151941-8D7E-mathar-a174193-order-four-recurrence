# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s fourth-order recurrence conjecture for OEIS A174193

## Original statement

    Work in $\mathbb{Q}[[x]]$ and define
    
    $$
    \begin{aligned}
    P(x)&=1-8x+13x^2+24x^3-48x^4,\\
    B(x)&=1-6x+x^2+34x^3-26x^4-4x^5,\\
    D(x)&=2x^2(1-x)(1-4x)^2.
    \end{aligned}
    $$
    
    Call $A(x)$ a source series if there is an $s(x)\in\mathbb{Q}[[x]]$ with $s(0)=1$, $s(x)^2=1-4x$, and $D(x)A(x)=P(x)-B(x)s(x)$.
    
    Does a source series exist, and does every such $A(x)$ have coefficients $a(n)=[x^n]A(x)$ satisfying Mathar’s recurrence for every integer $n\ge 4$?
    
    $$
    \begin{aligned}
    &-(n+2)(404489n-1866368)a(n)\\
    &\quad +(3147815n^2-8680082n-14098754)a(n-1)\\
    &\quad +2(-2336439n^2+652022n+14514849)a(n-2)\\
    &\quad +8(-1044770n^2+10585023n-20370553)a(n-3)\\
    &\quad +8(642982n-2004177)(2n-9)a(n-4)=0.
    \end{aligned}
    $$

## Source or original work

    R. J. Mathar, The On-Line Encyclopedia of Integer Sequences, A174193, contribution dated 14 June 2016. FORMULA, the entry labelled “Conjecture” immediately after “G.f.” The generating function is on the preceding two lines, and the OFFSET is 0,3.

## Definitions and assumptions

    The square root in the OEIS generating function uses the formal branch with $s(0)=1$. The equation is written after clearing the denominator. The OEIS index starts at $0$, so the four preceding coefficients are defined for every $n\ge 4$.
