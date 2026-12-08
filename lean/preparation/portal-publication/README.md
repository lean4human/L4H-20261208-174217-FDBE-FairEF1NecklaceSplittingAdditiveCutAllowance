# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Additive cut allowance for fair EF1 necklace splitting (Alon–Grabarz–Grytczuk–Więcławska, Question 6.1, first question)

## Original statement

    For every integer $t\geq 2$, does there exist a nonnegative integer $C_t$ with the following property?
    
    For every integer $k\geq 1$, take a finite open necklace $x_1,\ldots,x_n$ whose bead colours are drawn from $k$ colours, with the number of beads of each colour divisible by $t$. Let $v(x)\geq 0$ be an arbitrary real value for each bead $x$, shared by all recipients.
    
    The beads can be partitioned into $t$ labelled bundles $B_1,\ldots,B_t$ so that every bundle contains the same number of beads of each colour and there are at most $(t-1)(k+1)+C_t$ cuts. For each $r$ with $1\leq r<n$, a cut is counted between consecutive beads $x_r,x_{r+1}$ if they are assigned to different bundles.
    
    The same partition must be envy-free up to one bead (EF1). For every ordered pair of recipients $i,j$, require
    $$v(B_i)\geq v(B_j)-M(B_j),$$
    where $v(B)=\sum_{x\in B}v(x)$ and $M(B)$ is the largest bead value in $B$, with $M(\varnothing)=0$.

## Source or original work

    Noga Alon, Zuzanna Grabarz, Jarosław Grytczuk, and Marta Więcławska, Fair splitting of necklaces with valued beads, arXiv:2612.09956v1 (6 December 2026). §6.2, Question 6.1, first question (printed and PDF p. 24). The splitting, cut count, and EF1 condition follow Definition 1.1 (p. 2).

## Definitions and assumptions

    $t\geq 2$ and $k\geq 1$ are integers. Each colour count is divisible by $t$, and every recipient uses the same additive valuation with $v(x)\geq 0$ for every bead. The allowance $C_t$ is chosen from $t$ alone, before the colour count, necklace, and valuation are specified.
