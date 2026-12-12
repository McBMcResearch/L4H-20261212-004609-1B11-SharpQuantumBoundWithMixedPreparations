# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp quantum bound for the Hameedi–Tavakoli–Marques–Bourennane score with mixed preparations

## Original statement

    Determine the exact least upper bound $B$ of the Hameedi–Tavakoli–Marques–Bourennane score $A_{\mathrm{HTMB}}$ over all quantum models described below, allowing arbitrary mixed preparations and arbitrary positive finite dimension. Give an explicit exact value for $B$ and prove both that every feasible model has score at most $B$ and that for every $\varepsilon>0$ some feasible model has score greater than $B-\varepsilon$.

## Source or original work

    Armin Tavakoli, Emmanuel Zambrini Cruzeiro, Roope Uola, and Alastair A. Abbott, Bounding and Simulating Contextual Correlations in Quantum Theory, PRX Quantum, 2021. The question appears on page seven in footnote seven of section four, subsection B, for the score in equation thirty-three.

## Definitions and assumptions

    Let $T=\mathbb Z/3\mathbb Z$. For any positive integer $d$, the nine preparations are complex $d$-dimensional density matrices $\rho_{x_1,x_2}$ indexed by $(x_1,x_2)\in T^2$. Each is Hermitian positive semidefinite with trace one. The two measurements are arbitrary three-outcome positive operator-valued measures $\{E_{b\mid y}\}_{b\in T}$ for $y\in\{1,2\}$, so each effect is Hermitian positive semidefinite and $\sum_{b\in T} E_{b\mid y}=I_d$.
    
    For each $a\in\{1,2\}$, the three uniform mixtures indexed by $k\in T$ must be equal. With the fibre condition evaluated in $T$, these mixtures are
    $$
    \frac{1}{3}\sum_{\substack{(x_1,x_2)\in T^2\\ x_1+a x_2=k}}\rho_{x_1,x_2}.
    $$
    The score is the average Born probability of guessing the requested trit when the input pair and choice of trit are uniform.
    $$
    A_{\mathrm{HTMB}}=\frac{1}{18}\sum_{(x_1,x_2)\in T^2}\sum_{y=1}^2
    \operatorname{tr}\!\left(\rho_{x_1,x_2}E_{x_y\mid y}\right).
    $$
