# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Regularity of Nonzero Odd-Period Spectral-Invariant Points (Faust et al., Conjecture 3)

## Original statement

    For every odd period $q=2m+1>3$, every nonzero point of the specialized spectral-invariant zero set $V(I')$ is regular. Equivalently, for every $u\in\mathbb{C}^m\setminus\{0\}$ at which the $m$ generators $p'_1,\ldots,p'_m$ vanish, $$\det\!\left(\frac{\partial p'_k}{\partial u_j}(u)\right)_{1\le k,j\le m}\ne 0.$$

## Source or original work

    Matthew Faust, Leo Friedman, Gavin O’Malley, Rolando Ramos, and Aaryan Sharma, Algebraic Properties of the Ideal of Spectral Invariants for the Discrete Laplacian, arXiv:2602.08304v1, 9 February 2026. DOI 10.48550/arXiv.2602.08304. §5, Conjecture 3, odd-period clause, p. 11 (PDF p. 11).

## Definitions and assumptions

    Let $m\ge 2$ be an integer and $q=2m+1$. A $q\mathbb Z$-periodic potential takes the same value at sites that differ by a multiple of $q$. Use the antisymmetric potential $U=(u_1,\ldots,u_m,0,-u_m,\ldots,-u_1)$, where $u_1,\ldots,u_m$ are indeterminates over $\mathbb C$.
    
    For a potential $W$, let $L_W=L_W(1)$ be the Floquet matrix with diagonal $W$, entries $1$ between cyclically adjacent sites, and all other entries zero. Write $D_W(\lambda)=\det(L_W-\lambda\,\mathrm{Id})$, with $D_0$ for the zero potential. Define $$\zeta_U(\lambda)=D_U(\lambda)-D_0(\lambda),\qquad p'_k=(-1)^{q+k}[\lambda^{q-2k}]\zeta_U\quad(1\le k\le m),\qquad I'=\langle p'_1,\ldots,p'_m\rangle\subseteq\mathbb{C}[u_1,\ldots,u_m].$$ Here $[\lambda^d]$ extracts the coefficient of $\lambda^d$. Regularity uses the Jacobian of these $m$ generators of the defining ideal $I'$.
