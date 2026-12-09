# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kumari–Ghose–Mann monogamy conjecture for the qutrit Collins–Gisin–Linden–Massar–Popescu inequality

## Original statement

    Let $\rho_{ABC}$ be any density matrix on $(\mathbb C^3)^{\otimes 3}$. Its reduced density matrices are
    
    $$
    \rho_{AB}=\operatorname{Tr}_C\rho_{ABC},\qquad
    \rho_{BC}=\operatorname{Tr}_A\rho_{ABC},\qquad
    \rho_{AC}=\operatorname{Tr}_B\rho_{ABC}.
    $$
    
    For a reduced state $\sigma$, use the first qutrit in its ordered pair for the $A$ settings and the second for the $B$ settings. For $j,r\in\{0,1,2\}$ and $\theta\in\mathbb R^3$, set
    
    $$
    F_{jr}=\frac{\exp(2\pi\mathrm{i}jr/3)}{\sqrt{3}},\qquad
    U(\theta)=\operatorname{diag}\bigl(e^{-\mathrm{i}\theta(0)},e^{-\mathrm{i}\theta(1)},e^{-\mathrm{i}\theta(2)}\bigr).
    $$
    
    Apply $A_k=FU(\phi_k)$ or $B_l=F^\dagger U(\varphi_l)$ with $k,l\in\{1,2\}$ to the corresponding qutrit and measure in the computational basis. With $\Pi_j=|j\rangle\langle j|$, the joint probability is
    
    $$
    P(A_k=j,B_l=r)=\operatorname{tr}\bigl[(\Pi_j\otimes\Pi_r)(A_k\otimes B_l)\sigma(A_k^\dagger\otimes B_l^\dagger)\bigr].
    $$
    
    Sum the appropriate joint probabilities for each event, using arithmetic modulo $3$ on the outcomes. The expression in Eq. (4) is
    
    $$
    \begin{aligned}
    I_3(\sigma)={}&P(A_1=B_1)+P(B_1=A_2+1)+P(A_2=B_2)+P(B_2=A_1)\\
    &-P(A_1=B_1-1)-P(B_1=A_2)-P(A_2=B_2-1)-P(B_2=A_1-1).
    \end{aligned}
    $$
    
    Define the Bell value in Eq. (7) by
    
    $$
    \mathcal B_{\mathrm{CGLMP}}(\sigma)=\max_{\phi_1,\phi_2,\varphi_1,\varphi_2\in\mathbb R^3} I_3(\sigma).
    $$
    
    Write $b_{XY}=\mathcal B_{\mathrm{CGLMP}}(\rho_{XY})$, with the maximum taken independently for each pair. Is it true that for every $\rho_{ABC}$, at most one of $b_{AB},b_{BC},b_{AC}$ is strictly greater than $2$? Equivalently, do the following two implications always hold? The first is Eq. (35).
    
    $$
    \begin{aligned}
    b_{AB}>2&\ \Longrightarrow\ b_{BC}\le 2\ \text{ and }\ b_{AC}\le 2,\\
    b_{BC}>2&\ \Longrightarrow\ b_{AC}\le 2.
    \end{aligned}
    $$

## Source or original work

    Meenu Kumari, Shohini Ghose, and Robert B. Mann, Sufficient condition for nonexistence of symmetric extension of qudits using Bell inequalities, Phys. Rev. A 96, 012128 (2017), DOI 10.1103/PhysRevA.96.012128, arXiv:1704.06516v2. Section V, final paragraph, PDF p. 5, Eq. (35) and the surrounding conjecture. “The CGLMP inequality for 2-qutrit states is monogamous”. Definitions are in Section II A, PDF p. 2, Eqs. (4)–(7).

## Definitions and assumptions

    Each local Hilbert space is $\mathbb C^3$. The joint state is any positive semidefinite matrix $\rho_{ABC}$ of trace one. Each Bell test has two settings on each of the two qutrits and outcomes in $\mathbb Z/3\mathbb Z$.
