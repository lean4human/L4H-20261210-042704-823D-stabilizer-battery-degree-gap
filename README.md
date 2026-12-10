# Does the degree gap determine work in a stabilizer battery?

## Original statement

On $N$ qubits arranged on a cycle, give site $i$ the neighbours $i\pm 1,\ldots,i\pm K/2$ for an even degree $K$, with site indices taken modulo $N$. The unit-coupling stabilizer Hamiltonian is
$$
H_{N,K}=\sum_{i=0}^{N-1}X_i\prod_{d=1}^{K/2}Z_{i-d}Z_{i+d},
$$
where $X_i$ and $Z_i$ act as the Pauli operators $X$ and $Z$ on site $i$ and as the identity elsewhere. For the battery–charger pair $(K_b,K_c)$, let $g$ be any unit ground-state vector of $H_{N,K_b}$. Define the stored work at time $t$ by
$$
\begin{aligned}
\rho_g&=|g\rangle\langle g|,\qquad U_{K_c}(t)=\exp(-\mathrm{i}tH_{N,K_c}),\\
W_{N;K_b,K_c}(g,t)&=\operatorname{Tr}\!\left[(U_{K_c}(t)\rho_g U_{K_c}(t)^\dagger-\rho_g)H_{N,K_b}\right].
\end{aligned}
$$

Fix any $N>2$ with $4\nmid N$. Take any two ordered battery–charger pairs $(K_b,K_c)$ and $(L_b,L_c)$ with all four degrees positive, even and interior. Suppose the two degrees differ within each pair and $|K_c-K_b|=|L_c-L_b|$. Is it true that for every unit ground state $g$ of $H_{N,K_b}$, every unit ground state $h$ of $H_{N,L_b}$ and every real $t\ge 0$,
$$
W_{N;K_b,K_c}(g,t)=W_{N;L_b,L_c}(h,t)?
$$

This is the interior-degree version of the numerical trend reported in the first clause of the Remark for $N\le 10$.

## Source or original work

Ghosh, Konar, Francica, Pal and Sen(De), Quantum advantage unlocked: Charging quantum batteries with K-regular graph stabilizers. arXiv:2512.22908v2, §III.A.2, p. 6 (PDF p. 6), right-column Remark beginning “While it is logical to investigate”. The first trend concerns the case in which four does not divide N. The Remark repeats the same inequality in the contrast clause.

## Definitions and assumptions

An admissible degree is even and satisfies $2\le K\le K_{\max}(N)-2$, where $K_{\max}(N)=N-2$ for even $N$ and $N-1$ for odd $N$. In each pair the first degree is for the battery and the second for the charger. Each ground-state vector has unit norm and minimizes the expectation of its own battery Hamiltonian over all unit vectors.

## Source attribution

Authors: Debkanta Ghosh, Tanoy Kanti Konar, Gianluca Francica, Amit Kumar Pal, Aditi Sen(De)

Location: arXiv:2512.22908v2, §III.A.2, p. 6 (PDF p. 6), right-column Remark beginning “While it is logical to investigate”. The first trend concerns the case in which four does not divide N. The Remark repeats the same inequality in the contrast clause.

The paper reports a tentative equal-gap trend from small-system numerics. TrureTuring gives a formal refutation for the interior-degree version at N = 14, using (battery degree, charger degree) pairs (4, 8) and (2, 6) at time π/4. Both gaps are four and the respective stored works are 0 and 14.

Previous manuscript commit: `c74e35681d6980d112d442400aef4229a79aa0c8`

## 中文题面

把 $N$ 个量子比特排成一个环。对偶数度数 $K$，取格点 $i$ 的邻点为 $i\pm 1,\ldots,i\pm K/2$，格点编号按模 $N$ 计算。单位耦合的稳定子哈密顿量为
$$
H_{N,K}=\sum_{i=0}^{N-1}X_i\prod_{d=1}^{K/2}Z_{i-d}Z_{i+d},
$$
其中 $X_i$ 和 $Z_i$ 分别在格点 $i$ 作用为泡利算符 $X$ 和 $Z$，在其余格点上作用为恒等算符。对电池与充电器度数的有序对 $(K_b,K_c)$，取 $H_{N,K_b}$ 的任意单位基态向量 $g$，定义时刻 $t$ 的储存功为
$$
\begin{aligned}
\rho_g&=|g\rangle\langle g|,\qquad U_{K_c}(t)=\exp(-\mathrm{i}tH_{N,K_c}),\\
W_{N;K_b,K_c}(g,t)&=\operatorname{Tr}\!\left[(U_{K_c}(t)\rho_g U_{K_c}(t)^\dagger-\rho_g)H_{N,K_b}\right].
\end{aligned}
$$

对任意满足 $N>2$ 且 $4\nmid N$ 的 $N$，取两组电池与充电器度数 $(K_b,K_c)$ 和 $(L_b,L_c)$。四个度数都是正偶数内部度数，每组内两个度数相异，且 $|K_c-K_b|=|L_c-L_b|$。是否对 $H_{N,K_b}$ 的每个单位基态 $g$、$H_{N,L_b}$ 的每个单位基态 $h$ 以及每个实数 $t\ge 0$，都有
$$
W_{N;K_b,K_c}(g,t)=W_{N;L_b,L_c}(h,t)?
$$

原文 Remark 首句根据 $N\le 10$ 的数值观察提出了这一趋势。本题取其内部度数版本。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
