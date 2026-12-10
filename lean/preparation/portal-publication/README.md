# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the degree gap determine work in a stabilizer battery?

## Original statement

    On $N$ qubits arranged on a cycle, give site $i$ the neighbours $ipm 1,ldots,ipm K/2$ for an even degree $K$, with site indices taken modulo $N$. The unit-coupling stabilizer Hamiltonian is
    $$
    H_{N,K}=sum_{i=0}^{N-1}X_iprod_{d=1}^{K/2}Z_{i-d}Z_{i+d},
    $$
    where $X_i$ and $Z_i$ act as the Pauli operators $X$ and $Z$ on site $i$ and as the identity elsewhere. For the battery–charger pair $(K_b,K_c)$, let $g$ be any unit ground-state vector of $H_{N,K_b}$. Define the stored work at time $t$ by
    $$
    \begin{aligned}
    \rho_g&=|g\rangle\langle g|,\qquad U_{K_c}(t)=\exp(-\mathrm{i}tH_{N,K_c}),\\
    W_{N;K_b,K_c}(g,t)&=\operatorname{Tr}\!\left[(U_{K_c}(t)\rho_g U_{K_c}(t)^\dagger-\rho_g)H_{N,K_b}\right].
    \end{aligned}
    $$
    
    Fix any $N>2$ with $4\nmid N$. Take any two ordered battery–charger pairs $(K_b,K_c)$ and $(L_b,L_c)$ with all four degrees positive, even and interior. Suppose the two degrees differ within each pair and $|K_c-K_b|=|L_c-L_b|$. Is it true that for every unit ground state $g$ of $H_{N,K_b}$, every unit ground state $h$ of $H_{N,L_b}$ and every real $t\ge 0$,
    $$
    W_{N;K_b,K_c}(g,t)=W_{N;L_b,L_c}(h,t)?
    $$
    
    This is the interior-degree version of the numerical trend reported in the first clause of the Remark for $N\le 10$.

## Source or original work

    Ghosh, Konar, Francica, Pal and Sen(De), Quantum advantage unlocked: Charging quantum batteries with K-regular graph stabilizers. arXiv:2512.22908v2, §III.A.2, p. 6 (PDF p. 6), right-column Remark beginning “While it is logical to investigate”. The first trend concerns the case in which four does not divide N. The Remark repeats the same inequality in the contrast clause.

## Definitions and assumptions

    An admissible degree is even and satisfies $2\le K\le K_{\max}(N)-2$, where $K_{\max}(N)=N-2$ for even $N$ and $N-1$ for odd $N$. In each pair the first degree is for the battery and the second for the charger. Each ground-state vector has unit norm and minimizes the expectation of its own battery Hamiltonian over all unit vectors.
