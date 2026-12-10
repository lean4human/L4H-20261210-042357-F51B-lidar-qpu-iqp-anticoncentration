# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lidar’s anticoncentration conjecture for the QPU-restricted IQP ensemble

## Original statement

    Fix an integer $d\ge 3$. For each admissible size $n$, let $H_n$ be a fixed simple $D$-regular graph on $n$ labelled vertices, where $D\ge d$. A $d$-factor is a spanning $d$-regular subgraph of $H_n$. Draw $G$ uniformly from the $d$-factors of $H_n$. Independently draw $\theta_1,\ldots,\theta_n$ uniformly from $[0,2\pi)$.
    
    Let $W$ be the Hadamard gate, $Z_i$ the Pauli $Z$ operator on qubit $i$, and $R_Z(\theta)=e^{-i\theta Z/2}$. For arbitrary fixed one-qubit angles $v_i\in\mathbb R$, set
    $$
    H'_Z(G)=\sum_{i=1}^n v_i Z_i+\frac{\pi}{4}\sum_{\{i,j\}\in E(G)} Z_iZ_j,
    \qquad
    U_{G,\theta}=\left(\bigotimes_{i=1}^n W R_Z(\theta_i)\right)e^{-iH'_Z(G)}W^{\otimes n}.
    $$
    For each output string $s\in\{0,1\}^n$, write $P_{G,\theta}(s)=|\langle s|U_{G,\theta}|0^{\otimes n}\rangle|^2$.
    
    Do there exist $a,b>0$ depending only on $d$ such that, for every admissible size, hardware graph, choice of fixed angles, and output string $s$,
    $$
    \Pr_{G,\theta}\!\left[P_{G,\theta}(s)\ge a\,2^{-n}\right]\ge b?
    $$

## Source or original work

    Daniel A. Lidar, Digital-Analog-Digital Quantum Supremacy, arXiv:2512.07127v1, 8 December 2025. DOI 10.48550/arXiv.2512.07127. p. 4, Conjecture 2 and Eq. (20). Definition 1 spans pp. 3–4. The factor ensemble and IQP circuit are given in Eqs. (17)–(19), p. 4.

## Definitions and assumptions

    The hardware graph has $n\ge 1$ vertices and at least one $d$-factor. The degrees $d$ and $D$ are fixed independently of $n$ in each hardware family, with $3\le d\le D$. The angles $v_i$ are fixed before drawing the circuit instance. The probability is over the joint draw of the factor and the measurement angles.
