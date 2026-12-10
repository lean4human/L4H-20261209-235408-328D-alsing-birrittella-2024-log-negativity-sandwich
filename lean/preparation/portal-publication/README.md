# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alsing–Birrittella logarithmic-negativity sandwich for positive Hermitian amplitude ensembles

## Original statement

    In a fixed product basis of $\mathbb C^d\otimes\mathbb C^d$, take any finite ensemble of normalized vectors $|\psi_i\rangle=\sum_{n,m}(C_i)_{nm}|n,m\rangle$ whose amplitude matrices satisfy $C_i=C_i^\dagger\succeq 0$ and $\operatorname{Tr}(C_i C_i^\dagger)=1$. Let $p_i\ge 0$, $\sum_i p_i=1$, and $\rho=\sum_i p_i|\psi_i\rangle\langle\psi_i|$.
    
    Define the exact logarithmic negativity by $LN_e(\rho)=\log_2\|\rho^\Gamma\|_1$, where $\Gamma$ transposes the second subsystem and $\|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}$. For pure components and for the mixed state respectively, define
    $$
    \begin{aligned}
    N_a(C_i)&=\tfrac12\sum_{n\ne m}\big|(C_i)_{nn}(C_i)_{mm}-(C_i)_{nm}(C_i)_{mn}\big|,\\
    N_a(\rho)&=\tfrac12\sum_{n\ne m}\big|\rho_{nn,mm}-\rho_{nm,mn}\big|.
    \end{aligned}
    $$
    Each sum is over ordered pairs of basis indices. Set $LN_a(|\psi_i\rangle)=\log_2(1+2N_a(C_i))$ and $LN_a(\rho)=\log_2(1+2N_a(\rho))$.
    
    Does every such ensemble satisfy
    $$
    \sum_i p_i\,LN_a(|\psi_i\rangle)\ \le\ LN_e(\rho)\ \le\ LN_a(\rho),
    $$
    and, whenever every $C_i$ is real (equivalently, $C_i^\mathsf{T}=C_i$ for these Hermitian matrices), does $LN_e(\rho)=LN_a(\rho)$ hold?

## Source or original work

    In arXiv:2404.13725v1, Alsing and Birrittella report Eq. (22) and its real-amplitude upper equality from numerical experiments with Haar-sampled amplitudes. The question asks for these bounds and the stated equality for all finite ensembles with positive semidefinite amplitude matrices.

## Definitions and assumptions

    The two subsystems have the same arbitrary finite dimension. Each weight may be zero. The matrices $C_i$ may be singular and may fail to commute with one another. The lower bound averages the pure-state logarithms for the specified ensemble.

## Source attribution

Authors: Paul M. Alsing, Richard J. Birrittella

Location: arXiv:2404.13725v1, §IV.B, p. 11, Eq. (22) and the paragraph immediately following it, including upper equality for real amplitudes.

Alsing and Birrittella reported both inequalities and the real-amplitude upper equality numerically in Eq. (22) and its following paragraph. TrureTuring proves all three conclusions for finite positive semidefinite amplitude ensembles in D5.S3.Quantum.Information.AlsingBirrittellaLogNegativitySandwich.result at b253d330cf4d798996da941c53ba792e34f46e40.

Previous manuscript commit: `9f491e2144cf733a68fa0e0b84034fab57eb3338`

## 中文题面

在 $\mathbb C^d\otimes\mathbb C^d$ 的一个固定乘积基中，取任意有限归一化纯态系综，其中 $|\psi_i\rangle=\sum_{n,m}(C_i)_{nm}|n,m\rangle$，振幅矩阵满足 $C_i=C_i^\dagger\succeq 0$ 和 $\operatorname{Tr}(C_i C_i^\dagger)=1$。令 $p_i\ge 0$、$\sum_i p_i=1$，并设 $\rho=\sum_i p_i|\psi_i\rangle\langle\psi_i|$。

定义精确对数负性 $LN_e(\rho)=\log_2\|\rho^\Gamma\|_1$，其中 $\Gamma$ 表示对第二个子系统取偏转置，$\|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}$。对纯态分量与混态分别定义
$$
\begin{aligned}
N_a(C_i)&=\tfrac12\sum_{n\ne m}\big|(C_i)_{nn}(C_i)_{mm}-(C_i)_{nm}(C_i)_{mn}\big|,\\
N_a(\rho)&=\tfrac12\sum_{n\ne m}\big|\rho_{nn,mm}-\rho_{nm,mn}\big|.
\end{aligned}
$$
求和遍及所有互异基指标的有序对。置 $LN_a(|\psi_i\rangle)=\log_2(1+2N_a(C_i))$ 和 $LN_a(\rho)=\log_2(1+2N_a(\rho))$。

是否对每个这样的系综都有
$$
\sum_i p_i\,LN_a(|\psi_i\rangle)\ \le\ LN_e(\rho)\ \le\ LN_a(\rho),
$$
并且当每个 $C_i$ 都是实矩阵时（对厄米矩阵等价于 $C_i^\mathsf{T}=C_i$），有 $LN_e(\rho)=LN_a(\rho)$？
