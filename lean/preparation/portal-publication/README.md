# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bubble eigenstate completeness at the maximum bubble energy

## Original statement

    Mukherjee, Banerjee, Sengupta and Sen conjectured the following for the full constrained Hilbert space of their Hamiltonian $H_3$. For every positive even chain length $L$ with periodic boundary conditions, put $n_0=\lfloor L/5\rfloor$. For each $E\in\{n_0,-n_0\}$, the entire $E$-eigenspace is the complex linear span of the bubble eigenstates with energy $E$.
    
    To define those vectors, choose $n\leq n_0$ distinct bubble centres, with both directed cyclic distances between any two centres at least five. At centre $j$ the three-site blocks are $X_{1,j}=\lvert\uparrow\downarrow\uparrow\rangle$ and $X_{2,j}=\lvert\downarrow\uparrow\downarrow\rangle$, on sites $j-1,j,j+1$. Put either $X_j=(X_{1,j}+X_{2,j})/\sqrt{2}$ or $Y_j=(X_{1,j}-X_{2,j})/\sqrt{2}$ at each centre and put down spins on every site outside the blocks. The energy is $E=n_X-n_Y$, where $n_X+n_Y=n$. The empty choice gives the all-down vector at energy zero.
    
    The conjecture has an exact counterexample at $L=12$. With sites numbered modulo twelve, let $A_j$ and $B_j$ be the basis configurations with up-spin sets $\{j,j+3\}$ and $\{j,j+2,j+4\}$, respectively. The local flip rule gives $H_3 A_j=B_{j-1}+B_j$ and $H_3 B_j=A_j+A_{j+1}$. Thus $\sum_j(A_j\pm B_j)$ has energy $\pm2$, which is the claimed extremal bubble energy in absolute value. Every bubble vector at either energy has two centres. A two-centre bubble can have a basis configuration with only two up spins only when both blocks use their single-up component, in which case the two up spins sit at the separated centres. The coefficient at $A_0$ therefore vanishes throughout the bubble span, whereas it is one in each displayed eigenvector.

## Source or original work

    Bhaskar Mukherjee, Debasish Banerjee, K. Sengupta, and Arnab Sen. Minimal model for Hilbert space fragmentation with local constraints. Physical Review B, volume 104, article 155117, 2021. Section Three, page seven, the conjecture in the exact diagonalization comparison beside Table One.

## Definitions and assumptions

    The computational basis consists of all up and down spin configurations on the cycle in which adjacent sites are never both up, including across the periodic boundary. The Hilbert space is over $\mathbb C$. Set the coupling $w_s=1$. For each site $j$, the local term of $H_3$ exchanges $\uparrow\downarrow\uparrow$ and $\downarrow\uparrow\downarrow$ on sites $j-1,j,j+1$ with matrix element one when both exterior sites $j-2,j+2$ are down, leaving the other spins unchanged. Sum these local terms over all sites. The Lean target uses the bubble vectors without normalization, which preserves their complex span.
