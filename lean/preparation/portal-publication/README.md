# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Popov’s direct urn bijection for the m-Stirling shift identity

## Original statement

    Let $m\geq 1$ be a natural number. The $m$-Stirling numbers satisfy $T_m(0,k)=1$ when $k=0$ and $T_m(0,k)=0$ otherwise, $T_m(t+1,0)=0$, and
    $$T_m(t+1,k+1)=m\left\lfloor\frac{k+1}{m}\right\rfloor T_m(t,k+1)+T_m(t,k).$$
    Extend to integer columns by setting $\widehat T_m(t,z)=0$ for $z<0$ and $\widehat T_m(t,z)=T_m(t,z)$ for $z\geq 0$. The shift identity in Problem 9.1, for which the paper asks for a direct bijective proof in the urn model with capacity $m$, is that for all natural numbers $n,k$,
    $$\widehat T_m(n+m,k)=\sum_{j=0}^n\binom{n}{j}m^{n-j}\widehat T_m(j,k-m).$$

## Source or original work

    Vencislav Popov, m-Bell and m-Stirling numbers: Iterated binomial transforms, hyper-Bessel functions, and moments of the Conway–Maxwell–Poisson distribution, arXiv:2608.12011v1 (12 August 2026), DOI 10.48550/arXiv.2608.12011.

## Definitions and assumptions

    Here $m$ is a positive natural number and $n,k,t$ are natural numbers. The extended column index $z$ is an integer. The floor is taken before multiplication by $m$.
