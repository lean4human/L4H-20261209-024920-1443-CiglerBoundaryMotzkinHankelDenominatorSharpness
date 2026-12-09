# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reduced denominator for Cigler’s boundary-weighted Motzkin Hankel series

## Original statement

    For each integer $m\ge1$, let $R_m\in\mathbb Z[t,s][x]$ be the unique numerator in Cigler’s formula with the specified denominator $Q_m$.
    
    $$
    Q_m(x,t)=\prod_{j=0}^{\lfloor m/2\rfloor}A_{0,m-2j}(x,t)^{1+j(m-j)},
    \qquad
    \sum_{n\ge 0}d_m(n,t,s)x^n=\frac{R_m(x,t,s)}{Q_m(x,t)},
    \qquad
    \deg_x R_m=\binom{m+1}{3}+1.
    $$
    
    Is it true that for every $m\ge1$, every common divisor of $R_m$ and $Q_m$ in $\mathbb Z[t,s][x]$ is a unit? Equivalently, does each factor in the displayed product retain its full multiplicity over $\mathbb Q(t,s)$?

## Source or original work

    TrureTuring, Problems/cigler-boundary-motzkin-hankel.md, Triage, Open, at dev commit 150fa8326d7ceb83d193426db10090878718f520. The question concerns the denominator in Johann Cigler’s arXiv:2204.09910v4, §2, p. 9, equation (2.3).

## Definitions and assumptions

    The weights $t$ and $s$ are independent indeterminates. For nonnegative integers $\ell$ and $k$, let $M_{\ell,k}(t,s)$ be the sum of the weights of paths from $(0,0)$ to $(\ell,k)$ that stay at nonnegative height and use steps $(1,1)$, $(1,-1)$ and $(1,0)$. A path weight is the product of its step weights. The up and down steps have weight $1$, and a horizontal step has weight $s$ at height $0$ and $t$ at positive height. The empty path has weight $1$. For $n\ge 0$, use the height-zero column to define the Hankel determinant.
    
    $$
    d_m(n,t,s)=\det\bigl(M_{m+i+j,0}(t,s)\bigr)_{0\le i,j<n},
    \qquad d_m(0,t,s)=1.
    $$
    
    The factors use the Lucas polynomials of the paper.
    
    $$
    L_0(t)=2,\qquad L_1(t)=t,\qquad L_{r+2}(t)=tL_{r+1}(t)-L_r(t),
    $$
    $$
    A_{0,0}(x,t)=1-x,\qquad A_{0,r}(x,t)=1-L_r(t)x+x^2\quad(r>0).
    $$
    
    The denominator has constant coefficient $1$ in $x$. Division means multiplication by its formal power series inverse. The degree is taken before specializing $t$ or $s$. The path boundary conventions are $M_{0,0}=1$, $M_{0,k}=0$ for $k>0$, and $M_{\ell,k}=0$ for $k<0$. The unshifted sequence satisfies $d_0(n,t,s)=1$ and the question concerns positive shifts. The product has $x$-degree $m+1+\binom{m+1}{3}$.
