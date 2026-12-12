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

## Source attribution

Authors: Bhaskar Mukherjee, Debasish Banerjee, K. Sengupta, Arnab Sen

Location: Section Three, page seven, the conjecture beside Table One. Section Four, page eight, Equations Four dot One through Four dot Four. Their zero-momentum eigenstates on the twelve-site ring refute the conjecture.

Registration kind: `written-result`

Bhaskar Mukherjee, Debasish Banerjee, K. Sengupta and Arnab Sen proposed the conjecture and derived the dispersing eigenstates. The zero-momentum specialization on a twelve-site periodic ring gives energies of plus and minus two. The separated-centre construction in Section Three excludes those states from the bubble span.

Previous manuscript commit: `8b038b11205311edadeb0b7e9ce5d5f14f4cdc57`

## 中文题面

Bhaskar Mukherjee、Debasish Banerjee、K. Sengupta 和 Arnab Sen 对其哈密顿量 $H_3$ 在整个受约束希尔伯特空间上的谱提出了如下猜想。对每个正偶数链长 $L$，取周期边界条件，令 $n_0=\lfloor L/5\rfloor$。对每个 $E\in\{n_0,-n_0\}$，能量为 $E$ 的气泡本征态的复线性张成空间等于完整的能量 $E$ 本征空间。

构造气泡态时，选取 $n\leq n_0$ 个不同的中心，任意两个中心沿环两个方向的距离均至少为五。中心 $j$ 处的三站点构件为 $X_{1,j}=\lvert\uparrow\downarrow\uparrow\rangle$ 与 $X_{2,j}=\lvert\downarrow\uparrow\downarrow\rangle$，占据站点 $j-1,j,j+1$。每个中心放置 $X_j=(X_{1,j}+X_{2,j})/\sqrt{2}$ 或 $Y_j=(X_{1,j}-X_{2,j})/\sqrt{2}$，构件以外的站点全部取下自旋。能量为 $E=n_X-n_Y$，其中 $n_X+n_Y=n$。空配置给出零能量的全下自旋态。

链长 $L=12$ 给出精确反例。站点按模十二编号。令 $A_j$ 和 $B_j$ 分别为上自旋站点集合为 $\{j,j+3\}$ 和 $\{j,j+2,j+4\}$ 的基矢。局部翻转规则给出 $H_3 A_j=B_{j-1}+B_j$ 和 $H_3 B_j=A_j+A_{j+1}$。因此 $\sum_j(A_j\pm B_j)$ 的能量为 $\pm2$，其绝对值正是猜想中的最大气泡能量。任一符号所对应的气泡态都有两个中心。两中心气泡的展开项如果只有两个上自旋，两块就都必须取单上自旋分量，因而这两个上自旋位于至少相隔五站的中心。于是气泡张成空间在 $A_0$ 处的系数恒为零，而上述两个本征矢在该处的系数均为一。
