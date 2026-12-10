# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Milekhin–Adamska–Preskill Conjecture 1 on Schatten subadditivity for spacetime density matrices

## Original statement

    Let $A$ be a subsystem at time $0$ and $B$ a subsystem at time $t$. Take finite-dimensional complex Hilbert spaces with whole-system factorizations $H_A\otimes H_{\bar A}$ and $H_B\otimes H_{\bar B}$ at those times. Let $\rho$ be a density matrix on the initial space and $U$ be a unitary from the initial space to the final space. The spacetime density matrix $T_{AB}$ on $H_A\otimes H_B$ is characterized by
    
    $$\operatorname{Tr}\bigl(T_{AB}(O_A\otimes O_B)\bigr)=\operatorname{Tr}\bigl(\rho(O_A\otimes I_{\bar A})U^\dagger(O_B\otimes I_{\bar B})U\bigr).$$
    
    for every pair of linear operators $O_A$ on $H_A$ and $O_B$ on $H_B$. For real $p>1$, the Schatten $p$-norm is defined by
    
    $$\|M\|_p=\left(\operatorname{Tr}\bigl((M^\dagger M)^{p/2}\bigr)\right)^{1/p}.$$
    
    Does the following inequality hold for every such $T_{AB}$ and every real $p>1$?
    
    $$1+\|T_{AB}\|_p\geq \|\operatorname{Tr}_A T_{AB}\|_p+\|\operatorname{Tr}_B T_{AB}\|_p.$$

## Source or original work

    Alexey Milekhin, Zofia Adamska and John Preskill, Observable and computable entanglement in time, arXiv:2502.12240v2 (2025). § IV, item 9, Conjecture 1, Eq. (25), printed and PDF p. 4. Footnote a on p. 4 defines the Schatten norm. § II, Eqs. (4), (8) and (9), printed and PDF p. 2, give the ordered Wightman correlation, the tensor-product space and the trace characterization.

## Definitions and assumptions

    The initial matrix $\rho$ is positive semidefinite with trace $1$, and $U$ satisfies $U^\dagger U=I_{A\bar A}$ and $UU^\dagger=I_{B\bar B}$. The state and evolution are fixed across the operator pairs in the defining identity. The two subsystems may differ in dimension. The symbols $\operatorname{Tr}_A$ and $\operatorname{Tr}_B$ trace out the indicated factors.
