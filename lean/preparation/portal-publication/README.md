# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s all-level lower bound for the character second moment in SL₂

## Original statement

    For $0\le j\le k$, let $\Gamma_{p^k}(p^j)$ be the kernel of the entrywise reduction $G\to\mathrm{SL}_2(\mathbb Z/p^j\mathbb Z)$, where $G=\mathrm{SL}_2(\mathbb Z/p^k\mathbb Z)$. In particular $\Gamma_{p^k}(1)=G$ and $\Gamma_{p^k}(p^k)=\{I\}$. The character is $\chi(g)=\operatorname{Tr}(\rho(g))$ for a finite-dimensional complex irreducible representation $\rho$ of $G$. It is primitive if $\rho$ acts nontrivially on $\Gamma_{p^k}(p^{k-1})$, equivalently if $\rho$ does not factor through reduction modulo $p^{k-1}$.
    
    Does there exist an absolute constant $C>0$ such that for every prime $p$, every integer $k\ge1$, every integer $0\le j\le k$, and every primitive irreducible character $\chi$ of $G$,
    $$
      \sum_{g\in\Gamma_{p^k}(p^j)} |\chi(g)|^2
      \ \ge\ C\,\frac{p^{3k-j}}{k-j+1}\,?
    $$

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (21 June 2026), §5.2, Remark after Lemma 5.4. First posed in arXiv:2511.08445v1 (11 November 2025), §5.2, Remark after Lemma 5.4.

## Definitions and assumptions

    Let $p$ be any prime, $k$ a positive integer, $j$ an integer with $0\le j\le k$, and $\chi$ a primitive irreducible character of $\mathrm{SL}_2(\mathbb Z/p^k\mathbb Z)$.
