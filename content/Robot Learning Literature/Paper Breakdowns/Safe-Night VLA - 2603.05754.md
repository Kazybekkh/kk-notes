# Safe-Night VLA: thermal perception plus a runtime safety filter

**Paper:** [arXiv abstract](https://arxiv.org/abs/2603.05754) | [PDF](https://arxiv.org/pdf/2603.05754)  
**Authors:** Dian Yu, Qingchuan Zhou, Bingkun Huang, Majid Khadiv, Zewen Yang (TUM Munich Institute of Robotics and Machine Intelligence; arXiv v3, 20 Oct 2026). Thermo-VLA cites it as an IROS 2026 paper.  
**Back to:** [[Paper Breakdowns Index]] | **Start with:** [[Robot Learning Primer]] | **Related:** [[Thermo-VLA - 2611.11981]], [[ThermoAct - 2603.25044]], [[HEARTH - 2609.23418]]

Every claim below comes from the PDF text. Lines marked "my reading" or "my arithmetic" are mine.

## In plain words

Two things go wrong when a VLA works from RGB alone. It cannot see temperature (two identical bottles, one hot), and it can propose unsafe motions when the scene is unfamiliar. Safe-Night VLA tackles both. It feeds a **thermal** image and a **depth** image, next to the RGB image, into a pretrained VLA whose vision-language part stays frozen, and it passes every action through a **control barrier function (CBF) safety filter** before the arm moves.

The tests are three small diagnostic scenarios on a Franka arm: pick the hot or the cold bottle, dig up a buried hot object, and touch the real box while ignoring its mirror reflection. The authors also make the room look dark by dimming only the RGB stream.

## Maths you need first

**Damped least squares (differential inverse kinematics).** A robot's joint change $\Delta q$ produces an end-effector motion $J(q)\Delta q$. To track a desired motion $u$ while keeping joint steps small, minimise

$$
\|J\Delta q-u\|^2+\lambda\|\Delta q\|^2,\qquad \Delta q=(J^\top J+\lambda I)^{-1}J^\top u .
$$

> Tiny example, one joint: $J=2$, $u=1$, $\lambda=0.1$ gives $\Delta q=\frac{2\cdot1}{4+0.1}\approx0.488$, slightly under the exact answer $0.5$. The penalty $\lambda$ trades a little tracking accuracy for smaller, steadier steps, and keeps the matrix invertible near singular poses.

**Control barrier function (CBF).** Pick a function $h(q)$ that is $\ge0$ when the state is safe (here: distance to obstacles). Requiring

$$
\nabla h(q)^\top\Delta q+\gamma\,h(q)\ \ge\ 0
$$

lets the robot approach the boundary $h=0$ only slowly, and never cross it. The paper adds this as a linear constraint to the least-squares problem above, which makes the whole thing a convex quadratic program (**QP**), solved at every control step.

> Tiny example with made-up numbers. A wall at $q=1$, $h(q)=1-q$, so $\nabla h=-1$. Take $\gamma=0.5$ and $q=0.8$. The constraint becomes $-\Delta q+0.5\cdot0.2\ge0$, that is $\Delta q\le0.1$. If the policy asks for $\Delta q=0.3$ and $\lambda=0.1$, the unconstrained answer would be $0.3/(1+0.1)\approx0.27$, which breaks the bound, so the filter returns $0.1$.

**Pseudo-colour images.** A thermal or depth map is one number per pixel. A colormap turns each number into a 3-channel colour so a frozen RGB vision encoder can accept it. 

> Tiny example: depth is clipped to 5 m and mapped through the Turbo colormap. I assume it is scaled to $[0,1]$ first, so $2.5$ m lands halfway along the colormap.

**Normalised entropy.** For a distribution $p_1,\dots,p_n$ over image cells, $E=-\sum_i p_i\log p_i\,/\log n$. It is $1$ when attention is spread evenly and near $0$ when it is concentrated.

> Tiny example, $n=4$: $p=(0.25,0.25,0.25,0.25)$ gives $E=1$. $p=(0.97,0.01,0.01,0.01)$ gives $E\approx0.12$.

**Pearson correlation $r$.** It runs from $-1$ to $+1$ and measures how closely two lists of numbers move together. The paper uses it between an attention map and the true thermal intensities.

## The method, step by step

1. **Backbone.** GR00T-N1.5-3B. Its perception engine, EAGLE 2.5, is a SigLIP-2 400M vision encoder with a Qwen3-1.7B language model, joined by an MLP connector. The action head is a 16-layer Diffusion Transformer trained with flow matching.
2. **Three image views, no architecture change.** RGB; thermal (the camera's own pseudo-colour output, for example Iron or Rainbow palettes, cropped and aligned); depth (clipped to 5 m, Turbo colormap). All are resized to $224\times224$ and passed as separate image tokens with the text instruction.
3. **Missing modalities are zero images.** Variants that lack a modality get a zero-mask image tensor in its place, so every variant has the same token layout. Each variant (RGB-only, RGB-D, RGB-T, and the full RGB-T-D) is a **separately trained model**, not an inference-time ablation.
4. **What is trained.** 5,000 steps with the VLM backbone frozen. Only the action head components (the VLM projector and the DiT) get gradients. No LoRA. AdamW with $\beta_1=0.95$, $\beta_2=0.999$, weight decay $10^{-4}$, learning rate $3\times10^{-5}$ with cosine decay and a 5% warmup, batch 16 per GPU with 8 accumulation steps (effective 128), bfloat16.
5. **Asymmetric augmentation.** Random brightness, colour jitter, Gaussian noise and random crops are applied **only to the RGB view**. Thermal and depth only get deterministic resizing. The stated aim is to push the policy to use the thermal and geometric views.
6. **Action output.** A 7-D action: a desired end-effector delta pose $u_{\text{vla}}\in\mathbb R^6$ and a binary gripper command.
7. **CBF-QP safety filter at run time.** With the measured joints $q\in\mathbb R^7$, solve
$$
\begin{aligned}
\Delta q^{\text{safe}}=\arg\min_{\Delta q}\ &\|J(q)\Delta q-u_{\text{vla}}\|^2+\lambda\|\Delta q\|^2\\
\text{s.t.}\ \ &\nabla h_{\text{col}}(q)^\top\Delta q+\gamma h_{\text{col}}(q)\ge0,\\
&q_{\min}\le q+\Delta q\le q_{\max}.
\end{aligned}
$$
Here $h_{\text{col}}(q)$ is the minimum distance between the environment and a set of collision spheres attached to the arm links. The gripper command is handled separately.

![[figures/sn-pipeline.svg]]

**Data and hardware.** Franka Emika Panda arms with a master-slave teleoperation rig (master read at 500 Hz, slave commanded at 1000 Hz). A side-mounted Intel RealSense RGB-D camera and a low-cost Topdon TC001 thermal camera. In total 600 expert demonstrations of about 200 state-action pairs each: 100 for "pick the hot water bottle", 100 for "pick the cold water bottle", 200 for "dig up the buried hot object" and 200 for "touch the box".

**The three scenarios.**
- *Hot/cold bottle* (about 60 degrees C against about 20 degrees C). At run time a heated upright object absent from training is added as a distractor.
- *Buried object.* A chicken wing at about 50 degrees C, 0.5 cm under crystal cat litter. The paper explains the target as visible through a surface "thermal bloom". The success criterion is softened: unearthing the target counts.
- *Mirror.* "Touch the box" with a mirror that reflects a false box. This is scored from the **first predicted end-effector displacement** of the policy (open loop): a fixed 20 cm forward move means the far real box, 20 cm down means the near real box, and a move toward the reflection counts as deception.
- *Dim/night.* The RGB brightness is lowered in real time. Thermal and geometry are untouched, and no radiometric calibration is done, so thermal is a relative pseudo-colour signal.

## Key results

Success rates in the hot/cold bottle scenario, 50 trials, **no safety filter** (Table II of the paper):

| Variant | Normal light | Dim/night light |
|---|---|---|
| RGB-only | 32% | 0% |
| RGB-D | 24% | 10% |
| RGB-T | 78% | 10% |
| RGB-T-D (full model) | 72% | 56% |

![[figures/sn-dim-light.svg]]

- **Thermal is the decisive input for the two thermal scenarios.** Buried object, no filter, normal light: RGB-only 14%, RGB-D 24%, RGB-T 60%, full 74%. Dim light: 0%, 0%, 42%, 68%.
- **With the safety filter on**, hot/cold normal light becomes RGB-T 86% and full 82%. Dim light becomes RGB-T 22% and full 64%. Buried object with filter, normal light: full 78%, dim 72%.
- **Mirror scenario.** In normal light without the filter, RGB-T rejects the mirror in 12/20 trials against 2/20 for RGB-only and 3/20 for RGB-D. Turning the filter on raises RGB-T to 19/20 and the full model from 4/20 to 15/20. Dim light, full model: single-box success 12/20 to 18/20 and mirror rejection 5/20 to 17/20 with the filter. The authors say the filter is "a critical execution safeguard" here, because under dim light the policy emits backward motions outside the demonstrations that run into the modelled wall.
- **Attention check** (10 episodes, prompt "pick hot water"). With thermal input the normalised entropy is 0.052 against 0.228 with thermal masked, the Pearson $r$ with true thermal intensity moves from $-0.064$ to $+0.081$, and the share of attention mass on the hot object goes from 16.8% to 53.5%. The authors explicitly say this does **not** show thermodynamic reasoning, only that the frozen RGB encoder carries its saliency over to the pseudo-colour thermal view and the action head links "hot" to bright pixels.
- Their reading of the split: thermal resolves hidden physical state, while depth and the filter mostly improve how reliably a correct decision is executed under dim light.

My arithmetic on the sample size: at $N=50$ and a 78% rate the standard error is about 6 points, and at $N=20$ and 50% it is about 11 points. Mirror counts out of 20 are therefore coarse.

## Limits

The authors list these: the tasks are targeted diagnostics, not an open-ended benchmark; language is used only as physical conditioning; the study uses one pretrained model (GR00T-N1.5-3B) and has not scaled to larger foundation models; the CBF guarantee holds only for the modelled safe set with accurate state estimates and does not cover unmodelled dynamic obstacles. The thermal stream is a relative pseudo-colour image, so if the thermal contrast vanishes (thermal crossover, emissivity, ambient conditions) passive thermal input cannot recover it. The filter can also keep blocking similar infeasible actions without the policy recovering. The cold bottle, close to ambient temperature, is harder under dim light because its thermal contrast is weak. The mirror test is scored on the first predicted action, not on a closed-loop run.

Other points from the text: 100 or 200 demonstrations per task, a single robot platform, and only the RGB stream is degraded.

## How it relates to the FYP

- **It is a clean example of thermal treated as always reliable.** Dim light darkens RGB only, thermal is left as is, and fusion is fixed: all views go in as tokens every frame. The FYP gate would be the missing piece that scores each stream.
- **Evidence that a degraded stream can hurt even when another stream is clean (my reading).** In the hot/cold task, RGB-T falls from 78% to 10% under dim light without the filter, while its thermal input is unchanged. The paper does not claim the dimmed RGB is the cause, and attributes the more robust full model to depth. But it is the setting where a reliability gate would be expected to help, so the FYP can use it as a target condition.
- **A hand-set prior instead of a gate.** The paper corrupts only RGB during training, so the policy learns to lean on thermal and depth. The FYP's targeted modality dropout is the learned, per-sample version of the same idea, and the RGB-only augmentation is a useful baseline to include.
- **Zero-masking as the "dropped stream" condition.** Feeding a zero image for a missing modality is a simple way to simulate a dropped stream, and the FYP can use the same trick for training and evaluation.
- **Separate roles to keep in mind.** Thermal fixes perception; the CBF filter fixes execution safety. The FYP is about perception weighting, so safety filtering can be left out, but its result that the filter moves mirror rejection from 4/20 to 15/20 is a reminder that a gate should be evaluated for task success, not only target selection.
- **Hardware parallel.** A low-cost Topdon TC001 thermal camera and a RealSense, a similar class to what a low-cost SO-101 setup would use. The paper reports no calibration beyond the default palette, which is a known weakness to plan for.
