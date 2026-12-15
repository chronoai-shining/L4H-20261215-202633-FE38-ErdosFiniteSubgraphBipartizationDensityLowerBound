# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 111 on finite subgraphs exceeding every linear edge-deletion budget

## Original statement

    Let $G$ be any simple graph with chromatic number at least $\aleph_1$. Prove that for every real number $c$ there exist a positive integer $m$ and a subgraph $H$ of $G$ with exactly $m$ vertices such that making $H$ bipartite requires deleting strictly more than $cm$ of its edges.

## Source or original work

    Paul Erdős, On the combinatorial problems which I would most like to see solved (1981), Combinatorica 1, 25–42. PDF page 16 (folio 16 in the scan), opening of the last paragraph of Section VII, immediately before Section VIII.

## Definitions and assumptions

    Here $\aleph_1$ is the first uncountable cardinal. The chromatic number is the least cardinality of a set of colors that admits a proper vertex coloring. Edge deletion keeps all vertices of $H$. When $cm\ge 0$, the required obstruction is that deleting at most $\lfloor cm\rfloor$ edges cannot suffice.

## Source attribution

Authors: András Hajnal, Endre Szemerédi, Paul Erdős

Location: PDF page 16 (folio 16 in the scan), opening of the last paragraph of Section VII, immediately before Section VIII.

Erdős published this question of Hajnal, Szemerédi and Erdős in 1981. Plasma AI later proved the equivalent countable-colorability criterion, giving an affirmative answer. Claude Opus 5.5 in Claude Code wrote the complete argument and the prose blueprint and led the Lean formalization under human direction. GPT-6 Astra in Codex contributed proof steps and checked and revised the argument. The project lead checked the formal statements.

Previous manuscript commit: `95cb91a347389156fab5252e66f3898a2e4da408`

## 中文题名

Erdős 第 111 问的有限子图二分化删边密度下界

## 中文题面

设 $G$ 是任意色数至少为 $\aleph_1$ 的简单图。证明对每个实数 $c$，存在正整数 $m$ 和 $G$ 的一个恰有 $m$ 个顶点的子图 $H$，使得要把 $H$ 变成二分图，必须删去严格多于 $cm$ 条边。

## 中文假设

这里 $\aleph_1$ 是第一个不可数基数。色数是允许合法顶点着色的颜色集合的最小基数。删边保留 $H$ 的所有顶点。若 $cm\ge 0$，所求子图删去至多 $\lfloor cm\rfloor$ 条边仍无法变成二分图。

## 中文来源说明

Paul Erdős，《On the combinatorial problems which I would most like to see solved》（1981 年），Combinatorica 1，25–42 页。PDF 第 16 页（扫描页首印 16），第 VII 节末段开头，紧接第 VIII 节标题之前。
