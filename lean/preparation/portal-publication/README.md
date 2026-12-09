# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ganardi–Miller–Paterek–Żukowski Conjecture 1 on negativity and partial transpose distance to PPT states

## Original statement

    Fix any finite local dimensions $d_A,d_B\ge 1$. Let $\rho$ be a density matrix on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}$, and write $\mathrm{PPT}$ for the set of states with positive partial transpose on this same space. Does
    $$
    \inf_{\sigma\in\mathrm{PPT}} d_T(\rho,\sigma)=N(\rho)
    $$
    hold for every such $\rho$ and all such dimensions? Here
    $$
    d_T(\rho,\sigma)=\frac12\|\rho^{T_B}-\sigma^{T_B}\|_1,
    \qquad
    N(\rho)=\frac12\bigl(\|\rho^{T_B}\|_1-1\bigr).
    $$

## Source or original work

    Ray Ganardi, Marek Miller, Tomasz Paterek, and Marek Żukowski, Hierarchy of correlation quantifiers comparable to negativity, Quantum 6, 654 (2022). DOI 10.22331/q-2022-02-16-654. arXiv:2111.11887v2, 9 February 2022. arXiv:2111.11887v2, §2.1, Conjecture 1, printed p. 5. Printed p. 3, Notation and Definition 1, Eq. (1).

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. The set $\mathrm{PPT}$ consists of the density matrices $\sigma$ for which $\sigma^{T_B}$ is also positive semidefinite. The partial transpose acts in the computational basis of $B$, so $(X^{T_B})_{(i,j),(k,\ell)}=X_{(i,\ell),(k,j)}$. The trace norm is $\|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}$.
