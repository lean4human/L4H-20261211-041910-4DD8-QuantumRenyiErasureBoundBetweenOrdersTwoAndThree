# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Binary erasure lower bound for quantum Rényi information combining between orders two and three

## Original statement

    For every real order $2<\alpha<3$ and every pair of independent equiprobable binary classical–quantum inputs, let $Z=X_1\oplus X_2$ be the XOR of their classical bits. Set $H_i=\widetilde H_\alpha^\downarrow(X_i\mid B_i)_{\rho_i}$ for $i=1,2$ and $H_{\mathrm{out}}=\widetilde H_\alpha^\downarrow(Z\mid B_1B_2)_\tau$. With $K_i=\exp((1-\alpha)H_i)$ and $\delta=2^{1-\alpha}$, prove that
    
    $$
    H_{\mathrm{out}}\;\ge\;
    \frac{1}{1-\alpha}\log\left(\delta+\frac{(K_1-\delta)(K_2-\delta)}{1-\delta}\right).
    $$

## Source or original work

    Christoph Hirche, Xinyue Guan, and Marco Tomamichel, Chain Rules for Rényi Information Combining, arXiv:2305.02589v1 (4 May 2023), DOI 10.1109/ISIT54713.2023.10206941. PDF page 7, Section Five, subsection B, Conjecture Five dot 6, the first sentence after equation Five dot 16, restricted to orders strictly between two and three. The following sentence identifies binary erasure channels as equality cases.

## Definitions and assumptions

    Each $B_i$ is an arbitrary finite-dimensional complex Hilbert space. For each $i\in\{1,2\}$ and $x\in\{0,1\}$, $\sigma_{i,x}$ is a positive semidefinite matrix of trace one on $B_i$. The joint input is $\rho_1\otimes\rho_2$. The state $\tau_{ZB_1B_2}$ retains the XOR bit and both quantum systems after the controlled-NOT operation and the partial trace over $X_2$.
    
    $$
    \begin{aligned}
    \rho_i &=
      \tfrac12\sum_{x=0}^1 |x\rangle\langle x|\otimes \sigma_{i,x},\\
    \tau_{ZB_1B_2} &=
      \tfrac14\sum_{x_1,x_2\in\{0,1\}}
      |x_1\oplus x_2\rangle\langle x_1\oplus x_2|
      \otimes \sigma_{1,x_1}\otimes \sigma_{2,x_2}.
    \end{aligned}
    $$
    
    For a state $\omega_{AB}$, the sandwiched conditional Rényi entropy with the conditioning marginal fixed is defined by
    
    $$
    \widetilde H_\alpha^\downarrow(A\mid B)_\omega
      = \frac{1}{1-\alpha}\log\operatorname{Tr}\bigl[(M\omega_{AB}M)^\alpha\bigr],
    \qquad
    M=I_A\otimes\omega_B^{(1-\alpha)/(2\alpha)},\qquad
    \omega_B=\operatorname{Tr}_A\omega_{AB}.
    $$
    
    Matrix powers are spectral powers. Negative powers act on the support and take the value zero on the kernel. All logarithms are natural.
