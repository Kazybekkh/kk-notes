# Thermo-VLA: a thermal-aware VLA with gated residual modulation

**Paper:** [arXiv abstract](https://arxiv.org/abs/2611.11981) | [PDF](https://arxiv.org/pdf/2611.11981)  
**Authors:** Jingxuan Chen, Junshi Luo, Chencheng Dong, Xiaojian Nie, Tongge Huang, Qiang Huang (arXiv v1, 9 Nov 2026)  
**Back to:** [[Paper Breakdowns Index]] | **Start with:** [[Robot Learning Primer]] | **Related:** [[pi0 - 2410.24164]], [[ThermoAct - 2603.25044]], [[Safe-Night VLA - 2603.05754]], [[QMF - 2306.02050]]

Every claim below comes from the PDF text. Where a line is my own reading or arithmetic, it says so. The paper's appendices (hardware details, spectral analysis) are on its project website and are not in the PDF, so they are not covered here.

## In plain words

Most VLAs see only RGB, so an instruction like "pick up the cold bottle" is ambiguous when two bottles look the same. Thermo-VLA adds a thermal camera to a $\pi_{0.5}$ policy. Instead of feeding the thermal image in as one more picture, it first turns each thermal frame into two pictures, one that highlights things **colder than the background** and one that highlights things **hotter than the background**. Both are encoded, and a small gate that reads the instruction decides how much of the cold and the hot signal to add onto the RGB tokens of the head camera. The RGB tokens are never replaced, only nudged (a **residual**).

The authors test on a bimanual Unitree G1 humanoid with six real tasks and 1,307 demonstrations. On the four tasks that need temperature the mean success is 0.86, 18 percentage points above a $\pi_{0.5}$ that simply gets the thermal image as an extra camera.

## Maths you need first

**Residual connection.** Instead of replacing a vector $x$ by a new one, add a correction: $y = x + w\,r$. If the weight $w$ is $0$ the output is exactly $x$.

> Tiny example: $x=(2,\,-1,\,0.5)$, $r=(0.2,\,0.2,\,0)$, $w=0.5$ gives $y=(2.1,\,-0.9,\,0.5)$. With $w=0$ you get back $(2,\,-1,\,0.5)$.

**Softmax over two scores.** For scores $s_1,s_2$:

$$
\alpha=\frac{e^{s_1}}{e^{s_1}+e^{s_2}},\qquad \beta=\frac{e^{s_2}}{e^{s_1}+e^{s_2}},\qquad \alpha+\beta=1 .
$$

> Tiny example: scores $(2,0)$ give $\alpha\approx0.881$, $\beta\approx0.119$. Scores $(0,0)$ give $0.5$ and $0.5$. There is no pair of scores that makes both weights small, because they always add to $1$.

**Background calibration.** Let $b$ be the background intensity of a frame, $\mu$ a fixed target grey level and $I_{\max}$ the largest grey value. Re-centre the image so the background lands on $\mu$, then split by side:

$$
\begin{aligned}
k&=\operatorname{clip}(x_t-b+\mu,\,0,\,I_{\max}),\\
x_{\text{cold}}&=I_{\max}\,\frac{\min(k,\mu)}{\mu},\\
x_{\text{hot}}&=I_{\max}\,\frac{I_{\max}-\max(k,\mu)}{I_{\max}-\mu}.
\end{aligned}
$$

> Tiny example with made-up numbers $I_{\max}=255$, $\mu=100$, $b=60$ (the paper's text does not give $\mu$). A background pixel $x_t=60$ gives $k=100$, so $x_{\text{cold}}=x_{\text{hot}}=255$ (white). A colder pixel $x_t=40$ gives $k=80$, $x_{\text{cold}}=204$ (darker), $x_{\text{hot}}=255$. A hotter pixel $x_t=140$ gives $k=180$, $x_{\text{cold}}=255$, $x_{\text{hot}}\approx123$ (darker). The paper says the background is close to white and larger deviations are darker.

![[figures/tv-dual-branch.svg]]

**Cross-attention.** A query $q$ is compared with keys $k_i$, and the output is a weighted sum of values $v_i$: $O=\sum_i \operatorname{softmax}_i\!\big(q^\top k_i/\sqrt{d}\big)\,v_i$. The paper only says "cross-attention"; I am assuming the standard scaled dot-product form.

> Tiny example: $q=(1,0)$, keys $(2,0)$ and $(0,2)$, values $(1,0)$ and $(0,1)$, $d=2$. Scores are $(1.41,\,0)$, weights $(0.80,\,0.20)$, output $(0.80,\,0.20)$. The key that matches the query gets most of the weight.

**Flow matching.** Mix an action chunk $A$ with Gaussian noise $\epsilon$: $x_\tau=(1-\tau)A+\tau\epsilon$. The network learns a velocity field that moves from noise ($\tau=1$) back to actions ($\tau=0$). 

> Tiny example: $A=2$, $\epsilon=-1$, $\tau=0.25$ gives $x_\tau=0.75\cdot2+0.25\cdot(-1)=1.25$.

**Reading success rates.** With $N$ trials and true rate $p$, the standard error is about $\sqrt{p(1-p)/N}$. This is my arithmetic, not the paper's. At $N=20$ and $p=0.85$ it is about $0.08$, so gaps of $0.05$ between two methods are inside the noise.

## The method, step by step

1. **Inputs and output.** The policy sees a head RGB camera, left and right wrist RGB cameras, one thermal camera on the head (rigidly mounted at a fixed pose relative to the head RGB), the instruction $l$ and the robot state $s_t$. It predicts an action chunk $A_t\sim\pi_\theta(\cdot\mid x_r,x_t,l,s_t)$ of horizon $H$. Each arm has $d_a=8$ values (seven joints and one hand open/close). The base model is $\pi_{0.5}$.
2. **Encode RGB.** Each RGB view goes through a visual encoder $E_r$ and a projector $P_r$ to give tokens $Z^{i}_{\mathrm{rgb}}$ for $i\in\{\text{head, left, right}\}$.
3. **Estimate the background, per frame.** For every thermal frame, sample several patches near the **upper image boundary**, take their mean intensities and use the **mode** of those values as the background reference $b$.
4. **Dual-branch attribute decomposition.** Apply the formulas above to get $x_{\text{cold}}$ and $x_{\text{hot}}$. Both go through one shared SigLIP-based thermal encoder $E_t$ and then through the **same projector $P_r$ as RGB**, giving $Z_{\text{cold}}$ and $Z_{\text{hot}}$ with the same token layout as the RGB tokens.
5. **Text-gate cross-attention.** The text token $Z_{\text{text}}$ (built from the instruction and the discretised robot state) is the **query**. The cold and the hot tokens are keys and values, with shared attention parameters. This gives outputs $O_c$ and $O_h$.
6. **Gate.** Pool tokens (overbar) and build
$$
\begin{aligned}
u_t&=\big[\bar Z_{\text{text}};\ \bar O_c;\ \bar O_h;\ \bar O_c-\bar Z_{\text{text}};\ \bar O_h-\bar Z_{\text{text}}\big],\\
[\alpha,\beta]&=\operatorname{softmax}\big(\operatorname{MLP}(\operatorname{LN}(u_t))\big).
\end{aligned}
$$
7. **Residual injection into the head tokens only.**
$$
Z^{\text{cold}}_{\mathrm{rgb}}=Z^{\text{head}}_{\mathrm{rgb}}+\alpha Z_{\text{cold}},\qquad
Z^{\text{hot}}_{\mathrm{rgb}}=Z^{\text{head}}_{\mathrm{rgb}}+\beta Z_{\text{hot}} .
$$
The left and right wrist tokens are not modulated.
8. **Action generation.** The prefix $Z_T=[Z^{\text{cold}}_{\mathrm{rgb}};Z^{\text{hot}}_{\mathrm{rgb}};Z^{\text{left}}_{\mathrm{rgb}};Z^{\text{right}}_{\mathrm{rgb}};Z_{\text{text}}]$ goes through the Gemma backbone and conditions the action expert. The base model's flow matching is kept: training uses $x_\tau=(1-\tau)A_t+\tau\epsilon$ with $\epsilon\sim\mathcal N(0,I)$, and inference starts from noise and follows the predicted velocity field.

![[figures/tv-architecture.svg]]

**Data and protocol.** Six tasks, 1,307 expert demonstrations in total (156, 303, 236, 340, 173 and 99 for tasks I to VI). Each instruction is evaluated over 20 trials. Compared methods: ACT, $\pi_{0.5}$ (RGB only), $\pi_{0.5}$ (RGBT, thermal as an extra visual observation) and ThermoAct. Tasks I and III need only RGB (left/right position, object identity). Tasks II and IV pick by temperature. Task V is ranking (iced, mildly cool or hot coffee) and Task VI is exclusion (pick the cage whose mouse shows no thermal response).

## Key results

Success rates on the thermal tasks (Table II of the paper):

| Task | $\pi_{0.5}$ (RGBT) | ThermoAct | Thermo-VLA |
|---|---|---|---|
| II cold bottle | 0.80 | 0.45 | **1.00** |
| IV temperature-guided object | 0.85 | 0.55 | **0.86** |
| V coffee, relative temperature | 0.50 | 0.00 | **0.58** |
| VI dead-mouse cage | 0.55 | 0.50 | **1.00** |
| mean of the four (my arithmetic) | 0.68 | 0.38 | 0.86 |

![[figures/tv-results.svg]]

- On the RGB-only tasks, $\pi_{0.5}$ is slightly better than Thermo-VLA (Task I average 0.93 against 0.88, Task III 0.84 against 0.76). The authors suggest this may reflect $\pi_{0.5}$'s large-scale RGB pretraining and the lack of thermal pretraining. Among the RGB-thermal methods, Thermo-VLA degrades least on these tasks.
- **Generalisation (Table III).** Averages for Thermo-VLA against $\pi_{0.5}$ (RGBT) and ThermoAct: unseen objects 0.79 against 0.64 and 0.38, red illumination 0.76 against 0.68 and 0.35, unseen tablecloth 0.79 against 0.72 and 0.34. When temperatures are reassigned to seen objects (Task IV) Thermo-VLA gets 0.60, $\pi_{0.5}$ (RGBT) 0.10 and ThermoAct 0.50. The abstract's "0.78" is the mean of the three averages 0.79, 0.76, 0.79.
- **Ablations (Table IV).** Removing gated residual injection hurts most on the small unseen target (Task VI, 0.85 to 0.60). Replacing the dual-branch views with a pseudo-coloured thermal image lowers the scene-perturbation scores (0.90 to 0.85 and 0.88 to 0.80). Removing both brings it close to $\pi_{0.5}$ (RGBT).
- **Forcing the thermal residual to zero** drops every temperature task to about 0.5, while basic reaching, grasping and placing still work. The authors read this as: the RGB path keeps manipulation, the residual carries the temperature information.

![[figures/tv-residual-zero.svg]]

- **Colour transfer.** The same residual idea with red, green and blue attribute views (RGBRes) raises the mean over four colour-selection tests from 0.572 to 0.775 (for example Task VII 0.707 to 0.873 and the real-robot Task VIII 0.600 to 0.900). So the mechanism is not specific to temperature.
- Spectral analysis in the paper (details on the website) says most of the residual variation sits in a few principal components.

## Limits

- One real robot (Unitree G1) for the thermal method. The colour variant also ran in simulation on a Franka (LIBERO), but that is not the thermal model.
- Thermal inputs are never degraded in the experiments. The generalisation tests change RGB (red light, tablecloths), object identity, temperature assignment and the size of the thermal region. Thermal crossover, saturation by a hot distractor or a dropped thermal stream are not tested.
- The relative-temperature task V stays hard (0.58). The authors say cold versus cool needs temperature-magnitude information that the cold/hot split does not carry, and plan to add it.
- Small thermal targets are harder (Task VI object 0.85 against 1.00), so the size of the visible thermal region matters.
- Slightly lower than $\pi_{0.5}$ on RGB-only tasks.
- 20 trials per instruction, so many gaps are within about $\pm0.1$ (my arithmetic above).

## How Thermo-VLA differs from a per-frame reliability gate

This is the closest prior work to the FYP, so the difference needs to be exact. The FYP gate, as drafted, outputs one score $g(c,t)\in[0,1]$ for every camera $c$ at every frame $t$, reads only that camera's image features (never the instruction), multiplies that camera's tokens by the score, and is supervised with known corruption labels plus targeted modality dropout.

| | Thermo-VLA gated residual modulation | FYP per-frame reliability gate |
|---|---|---|
| Question answered | Which temperature attribute (cold or hot) does the instruction need? | How far can this camera be trusted at this frame? |
| Gate inputs | Pooled text token (instruction and state) plus text-queried cross-attention outputs over the cold and hot tokens, and their differences. RGB tokens are not an input. | That camera's own visual features. The instruction is deliberately excluded. |
| Gate output | $[\alpha,\beta]$ from a softmax, so $\alpha+\beta=1$ | One independent score per camera in $[0,1]$ |
| What is scaled | The two thermal residuals, before they are added to the head RGB tokens | The camera's visual tokens |
| Can thermal be switched off? | Not by the gate: the two weights sum to 1. The paper's "residual $=0$" test is done by hand, not by the model. | Yes, $g_{\text{th}}\to0$ |
| Is RGB gated? | No. RGB is the identity path at weight 1. | Yes, every stream has a score. |
| Training signal | The paper describes no gate-specific loss or label. Training keeps the base model's flow-matching objective. | Gate supervision from corruption labels plus targeted dropout |
| Degradation tested | RGB appearance shifts, new objects, small thermal targets. No thermal failure. | RGB and thermal failures (dark, glare, crossover, saturation, dropped stream) |
| Robots | Unitree G1 (thermal) | SO-101, stretch goal Dobot Magician |

![[figures/tv-gate-vs-reliability.svg]]

A few precise points:

- **It is recomputed every forward pass, but it is not about sensor health.** The text token includes the discretised robot state, and the cross-attention outputs depend on the thermal tokens, so the weights can change from frame to frame. What they encode is relevance to the instruction, not whether the frame is usable.
- **The only per-frame statistic about thermal quality is the background reference $b$.** It is a calibration (re-centre the background to $\mu$), not a score, and as described nothing downstream reads it as a confidence.
- **The softmax cannot report "distrust both".** With $\alpha+\beta=1$ the gate can only trade cold against hot. A per-stream sigmoid gate can output a low score for thermal and a high one for RGB, or the reverse, or both low.
- **Per-frame RGB-versus-thermal weighting is untested here.** There is no experiment where the thermal frame is corrupted and the model has to lean on RGB.

## How it relates to the FYP

- **It is the main "gating thermal by something" baseline to beat or reproduce.** A fair comparison condition is a Thermo-VLA-style gate (instruction-conditioned, softmax) on the same degraded data, next to the reliability gate. This is separate from the task-router baseline already in the draft.
- **Its naive fusion baseline matches the FYP's.** $\pi_{0.5}$ (RGBT) feeds thermal as an extra camera. That is the "naive fusion" row of the FYP baselines.
- **Reuse its task design.** Its six tasks separate position, identity, temperature, ranking and exclusion, with 20 trials per instruction. The FYP can keep a similar split and add the degradation conditions (dark, glare, crossover, dropped stream) that this paper never applies to thermal.
- **A gap the FYP fills.** Nobody here corrupts thermal. The expected pattern to look for is gate scores that fall when the thermal stream is flattened and stay high when it is clean.
- **Cost of thermal on RGB-only tasks.** Thermo-VLA loses about 0.05 to 0.08 on tasks I and III. A reliability gate should be checked for the same cost.
- **Across robots.** The paper does not move the thermal method to a second robot, so the FYP's SO-101 to Dobot transfer would be new evidence.
- **Compute and code.** The paper builds on $\pi_{0.5}$ and a Gemma backbone, while the FYP uses SmolVLA with [[LeRobot - 2602.22818]]. The residual-injection idea carries over to a smaller backbone, but the paper gives no numbers for that.
