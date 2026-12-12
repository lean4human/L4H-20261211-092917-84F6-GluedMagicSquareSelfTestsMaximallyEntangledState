# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The glued magic square self-tests a maximally entangled state

## Original statement

    Does the glued magic square game self-test the maximally entangled state of local dimension four, $\lvert\Phi_4\rangle=\frac12\sum_{j=0}^{3}\lvert j\rangle_A\otimes\lvert j\rangle_B$?
    
    Show that a strategy with $\lvert\Phi_4\rangle$ wins with probability one and that there exist $\varepsilon_0\ge 0$ and a continuous $\delta\colon[0,\infty)\to[0,\infty)$ with $\delta(0)=0$ satisfying the following condition. For every $0\le\varepsilon\le\varepsilon_0$ and every finite-dimensional projective quantum strategy with shared unit vector $\lvert\psi\rangle\in H_A\otimes H_B$ and winning probability at least $1-\varepsilon$, there exist finite-dimensional auxiliary Hilbert spaces $K_A,K_B$, local linear isometries $U_A\colon H_A\to\mathbb C^4\otimes K_A$ and $U_B\colon H_B\to\mathbb C^4\otimes K_B$, and a unit vector $\lvert\eta\rangle\in K_A\otimes K_B$ such that
    $$
    \big\|(U_A\otimes U_B)\lvert\psi\rangle-\lvert\Phi_4\rangle\otimes\lvert\eta\rangle\big\|\le\delta(\varepsilon).
    $$
    In the equation, the tensor factors on the right are ordered to match the two local output spaces. The conclusion concerns the shared state.

## Source or original work

    David Cui, Arthur Mehta, Hamoon Mousavi, and Seyed Sajjad Nezhadi, A generalization of CHSH and the algebraic structure of optimal strategies, Quantum 4, 346 (2020). The question appears in Further work, item six, on page eight of the fifth preprint version. The game is specified in Section Nine, Figure Four.

## Definitions and assumptions

    Read an index in a tuple as a variable with values in $\{-1,+1\}$. The ten tuples in $\mathcal C_+$ have prescribed product $+1$. The glued tuple $c_-$ has prescribed product $-1$.
    $$
    \begin{aligned}
    \mathcal C_+={}&\{(1,2,3),(4,5,6),(7,8,9),(10,11,12),(13,14,15),(16,17,18),\\
    &\qquad(1,4,7),(2,5,8),(11,14,17),(12,15,18)\},\\
    c_-={}&(3,6,9,10,13,16).
    \end{aligned}
    $$
    The referee uniformly samples one of the thirty-six pairs $(c,j)$ with $j$ a variable in context $c$. Alice receives $c$ and assigns a sign to every variable in it. Bob receives $j$ and returns one sign. They win when Alice's product equals the prescribed sign and her sign at $j$ equals Bob's. A strategy uses finite-dimensional complex Hilbert spaces, a bipartite unit vector and a complete projective measurement for each input. For the projections $E_{c,x}$ and $F_{j,y}$ corresponding to outcomes $x$ and $y$, their joint probability on input $(c,j)$ is
    $$
    \big\|(E_{c,x}\otimes F_{j,y})\lvert\psi\rangle\big\|^2.
    $$
    Averaging the sum of these probabilities over the accepted outcomes for each of the thirty-six inputs gives the winning probability.

## Source attribution

Authors: David Cui, Arthur Mehta, Hamoon Mousavi, Seyed Sajjad Nezhadi

Location: Further work, item six, page eight of the fifth preprint version. See also Preliminaries on pages ten through twelve and Section Nine, Figure Four, on page thirty-nine.

Cui, Mehta, Mousavi, and Nezhadi posed the state self-testing question and gave explicit perfect strategies. Their fifth preprint version credits Laura Mančinska, Thor Gabelgaard Nielsen, and Jitendra Prakash with the affirmative answer and reports their self-testing result for convex combinations of the two strategies.

Previous manuscript commit: `216b05742d2edefa0b0a939bb68b782c05378ad1`

## 中文题面

粘合魔方阵游戏是否自测试局部维数为四的最大纠缠态 $\lvert\Phi_4\rangle=\frac12\sum_{j=0}^{3}\lvert j\rangle_A\otimes\lvert j\rangle_B$？

证明存在使用 $\lvert\Phi_4\rangle$ 且胜率为一的策略，并且存在 $\varepsilon_0\ge 0$ 和满足 $\delta(0)=0$ 的连续函数 $\delta\colon[0,\infty)\to[0,\infty)$，使得下列条件成立。对每个 $0\le\varepsilon\le\varepsilon_0$，以及每个共享单位向量 $\lvert\psi\rangle\in H_A\otimes H_B$ 且胜率至少为 $1-\varepsilon$ 的有限维投影测量量子策略，存在有限维辅助希尔伯特空间 $K_A,K_B$、局部线性等距映射 $U_A\colon H_A\to\mathbb C^4\otimes K_A$ 和 $U_B\colon H_B\to\mathbb C^4\otimes K_B$，以及单位向量 $\lvert\eta\rangle\in K_A\otimes K_B$，使得
$$
\big\|(U_A\otimes U_B)\lvert\psi\rangle-\lvert\Phi_4\rangle\otimes\lvert\eta\rangle\big\|\le\delta(\varepsilon).
$$
式中，右侧张量因子按两方的局部输出空间重排。结论描述的是共享状态。
