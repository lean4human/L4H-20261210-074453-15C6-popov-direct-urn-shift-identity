# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Popov’s Problem 9.1 on a direct urn bijection for the m-Stirling shift identity

## Original statement

    In the $m$-compartment urn model, give a direct bijective proof of the following shift identity for the second-kind $m$-Stirling numbers $S_m(t,k)$.
    
    $$
    S_m(n+m,k)=\sum_{j=0}^{n}\binom{n}{j}m^{n-j}S_m(j,k-m).
    $$
    
    For $k=m+r$ with $r\ge 0$, exhibit chronological deletion and reinsertion as inverse maps. The first $m$ placements fill the first urn. On deletion, record the set $J$ of tail positions that avoid that urn, the first-urn compartment of each complementary tail position, and the residual arrangement on $J$ in its original order with exactly $r$ occupied compartments. On reinsertion, restore the first $m$ placements and interleave the residual and recorded first-urn placements in their original positions. Count these data by the size of $J$ to obtain the shift identity. For $k<m$, account for the empty set of source arrangements and the negative residual column.

## Source or original work

    Vencislav Popov, arXiv:2608.12011v1, 12 August 2026, DOI 10.48550/arXiv.2608.12011. Problem Nine dot One in Section Nine, subsection Three, printed page twenty-nine, asks for a direct urn bijection. Definition Seven dot One and Theorem Seven dot Three are on printed pages twenty-one and twenty-two. The urn model is on printed page twenty-six, with its first-use convention on printed page thirteen.

## Definitions and assumptions

    Let $m$ be a positive integer and let $n,k,t$ be nonnegative integers. Place labeled marbles in label order. Each urn has $m$ compartments. A used compartment may receive another marble only when every compartment in its urn is occupied. A new urn may be opened only when every urn already in use is full. Identify arrangements under permutations of urns and independent permutations of compartments within each urn. The column $k$ counts the occupied compartments. Number the urns and the compartments within each urn by first use, with the first marble distinguishing the first urn.
    
    For $k\ge 0$, let $S_m(0,k)=\delta_{0,k}$. Set $S_m(t,k)=0$ for $k<0$. For $t,k\ge 0$ the recurrence is
    $$
    S_m(t+1,k)=m\left\lfloor k/m\right\rfloor S_m(t,k)+S_m(t,k-1).
    $$

## Source attribution

Authors: Vencislav Popov

Location: Problem Nine dot One in Section Nine, subsection Three, printed page twenty-nine of arXiv:2608.12011v1. The preceding numerical theorem is on printed page twenty-two and the general urn model is on printed page twenty-six.

Vencislav Popov proved the numerical shift identity by induction before posing the direct urn bijection problem. Trureturing supplied chronological deletion and reinsertion on the urn arrangements and obtained the identity by counting.

Previous manuscript commit: `623da699ef7269dd38abcc30e1eeb77b1405a84e`

## 中文题名

Popov 第 9.1 问（第二类 m-Stirling 数移位恒等式的直接双射）

## 中文题面

在每盒有 $m$ 个格子的模型中，给出第二类 $m$-Stirling 数 $S_m(t,k)$ 的下列移位恒等式的直接双射证明。

$$
S_m(n+m,k)=\sum_{j=0}^{n}\binom{n}{j}m^{n-j}S_m(j,k-m).
$$

当 $k=m+r$ 且 $r\ge 0$ 时，构造互为逆映射的按序删除与重插。最先放入的 $m$ 颗弹珠填满第一个盒子。删除第一盒时，记录余下位置中避开该盒的集合 $J$、其余各位置在第一盒中的格子，以及按原顺序在 $J$ 上形成的、恰占用 $r$ 个格子的剩余摆放。重插时，恢复最先放入的 $m$ 颗弹珠，并把剩余摆放与记录在第一盒中的摆放按原位置交错插回。按 $J$ 的大小分类计数，得到移位恒等式。当 $k<m$ 时，说明源摆放集合为何为空，以及剩余列指标为负时如何处理。

## 中文假设

设 $m$ 为正整数，$n,k,t$ 为非负整数。按标签顺序逐颗放入弹珠，每个盒子有 $m$ 个格子。只有同一盒子的所有格子都已占用时，才可向已占用的格子再放入弹珠。只有所有已启用的盒子都已填满时，才可启用新盒子。任意重排盒子及各盒内的格子所得的摆放视为同一摆放。列指标 $k$ 计数已占用的格子。按首次使用的顺序为各盒及盒内的格子编号，第一颗弹珠确定第一盒。

当 $k\ge 0$ 时，令 $S_m(0,k)=\delta_{0,k}$。当 $k<0$ 时，令 $S_m(t,k)=0$。对 $t,k\ge 0$，递推关系为
$$
S_m(t+1,k)=m\left\lfloor k/m\right\rfloor S_m(t,k)+S_m(t,k-1).
$$

## 中文来源说明

Vencislav Popov，arXiv:2608.12011v1，二〇二六年八月十二日，DOI 10.48550/arXiv.2608.12011。第九节第三小节的第九点一问位于印刷页码第二十九页，要求构造直接双射。定义七点一和定理七点三分别见印刷页码第二十一页和第二十二页。盒模型见第二十六页，首次使用的编号约定见第十三页。

## Mathematical value

The first urn explains the shift by one full urn. Each later marble placed there contributes an independent choice among its compartments.

## 中文价值说明

第一个盒子被填满，因而列指标恰好减少一个盒子的容量。其后进入该盒的每颗弹珠都可独立选择其中的格子。
