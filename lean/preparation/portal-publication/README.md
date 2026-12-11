# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete sets of mutually unbiased bases and projective toric designs outside prime-power dimensions

## Original statement

    For every positive integer $d$ that is not a prime power, a complete set of mutually unbiased bases in $\mathbb{C}^{d}$ exists if and only if there exists a uniformly weighted projective toric $2$-design $X$ in $P(\mathbb{T}^{d})$ with $|X|=d^2$ such that $X$ is not a subgroup of $P(\mathbb{T}^{d})$.

## Source or original work

    Joseph T. Iosue, T. C. Mooney, Adam Ehrenberg, Alexey V. Gorshkov. Projective toric designs, quantum state designs, and mutually unbiased bases. Quantum, volume 8, article 1546, 2024. Section Four, subsection Three, Conjecture Four dot Eight, page Fifteen.

## Definitions and assumptions

    A prime power is an integer $p^k$ with $p$ prime and $k$ a positive integer. In the paper's definition, a complete set of mutually unbiased bases is a set of $d(d+1)$ distinct lines in $\mathbb{C}^d$ whose unit representatives have squared absolute inner product in $\{0,1/d\}$ for every pair of distinct lines. Under these conditions the lines automatically form a uniformly weighted quantum state $2$-design, as noted in footnote six of the paper.
    
    Write $\mathbb{T}=\mathbb{R}/(2\pi\mathbb{Z})$ and $P(\mathbb{T}^{d})=\mathbb{T}^{d}/\{(t,\ldots,t):t\in\mathbb{T}\}$. Each class has a unique representative with first coordinate zero. A finite nonempty set $X$ is a uniformly weighted projective toric $2$-design if the following holds for all $a_1,a_2,b_1,b_2\in\{1,\ldots,d\}$, with repetitions allowed and double braces denoting multisets.
    $$
    \frac{1}{|X|}\sum_{\phi\in X}
      e^{\mathrm{i}(\phi_{a_1}+\phi_{a_2}-\phi_{b_1}-\phi_{b_2})}
    =\begin{cases}
    1 & \text{if } \{\!\{a_1,a_2\}\!\}=\{\!\{b_1,b_2\}\!\},\\
    0 & \text{otherwise}.
    \end{cases}
    $$
