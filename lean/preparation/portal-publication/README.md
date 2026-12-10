# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the degree gap determine work in a stabilizer battery?

## Original statement

    On $N$ qubits arranged on a cycle, give site $i$ the neighbours $i\pm 1,\ldots,i\pm K/2$ for an even degree $K$, with site indices taken modulo $N$. The unit-coupling stabilizer Hamiltonian is
    $$
    H_{N,K}=\sum_{i=0}^{N-1}X_i\prod_{d=1}^{K/2}Z_{i-d}Z_{i+d},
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

## Source attribution

Authors: Debkanta Ghosh, Tanoy Kanti Konar, Gianluca Francica, Amit Kumar Pal, Aditi Sen(De)

Location: arXiv:2512.22908v2, §III.A.2, p. 6 (PDF p. 6), right-column Remark beginning “While it is logical to investigate”. The first trend concerns the case in which four does not divide N. The Remark repeats the same inequality in the contrast clause.

The paper reports a tentative equal-gap trend from small-system numerics. TrureTuring gives a formal refutation for the interior-degree version at N = 14, using (battery degree, charger degree) pairs (4, 8) and (2, 6) at time π/4. Both gaps are four and the respective stored works are 0 and 14.

Previous manuscript commit: `c74e35681d6980d112d442400aef4229a79aa0c8`

## 中文题面

把 $N$ 个量子比特排成一个环。对偶数度数 $K$，取格点 $i$ 的邻点为 $i\pm 1,\ldots,i\pm K/2$，格点编号按模 $N$ 计算。单位耦合的稳定子哈密顿量为
$$
H_{N,K}=\sum_{i=0}^{N-1}X_i\prod_{d=1}^{K/2}Z_{i-d}Z_{i+d},
$$
其中 $X_i$ 和 $Z_i$ 分别在格点 $i$ 作用为泡利算符 $X$ 和 $Z$，在其余格点上作用为恒等算符。对电池与充电器度数的有序对 $(K_b,K_c)$，取 $H_{N,K_b}$ 的任意单位基态向量 $g$，定义时刻 $t$ 的储存功为
$$
\begin{aligned}
\rho_g&=|g\rangle\langle g|,\qquad U_{K_c}(t)=\exp(-\mathrm{i}tH_{N,K_c}),\\
W_{N;K_b,K_c}(g,t)&=\operatorname{Tr}\!\left[(U_{K_c}(t)\rho_g U_{K_c}(t)^\dagger-\rho_g)H_{N,K_b}\right].
\end{aligned}
$$

对任意满足 $N>2$ 且 $4\nmid N$ 的 $N$，取两组电池与充电器度数 $(K_b,K_c)$ 和 $(L_b,L_c)$。四个度数都是正偶数内部度数，每组内两个度数相异，且 $|K_c-K_b|=|L_c-L_b|$。是否对 $H_{N,K_b}$ 的每个单位基态 $g$、$H_{N,L_b}$ 的每个单位基态 $h$ 以及每个实数 $t\ge 0$，都有
$$
W_{N;K_b,K_c}(g,t)=W_{N;L_b,L_c}(h,t)?
$$

原文 Remark 首句根据 $N\le 10$ 的数值观察提出了这一趋势。本题取其内部度数版本。
