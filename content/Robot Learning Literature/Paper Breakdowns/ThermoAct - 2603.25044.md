# ThermoAct: a VLM planner over a thermal-aware VLA

**Paper:** [arXiv abstract](https://arxiv.org/abs/2603.25044) | [PDF](https://arxiv.org/pdf/2603.25044)  
**Authors:** Young-Chae Son, Dae-Kwan Ko, Yoon-Ji Choi, Soo-Chul Lim (Dongguk University, Seoul; arXiv v3, 22 Oct 2026; the PDF says it was accepted on 3 Feb 2026)  
**Back to:** [[Paper Breakdowns Index]] | **Start with:** [[Robot Learning Primer]] | **Related:** [[Thermo-VLA - 2611.11981]], [[Safe-Night VLA - 2603.05754]], [[pi0 - 2410.24164]]

Every claim below comes from the PDF text. Lines marked "my reading" or "my arithmetic" are mine.

## In plain words

Commands such as "give me a cold Coke" need two abilities: noticing temperature, and chaining several steps (fetch the Coke, or if it is warm, make ice first). ThermoAct splits these jobs. A **VLM planner** (Gemini 2.0 Flash) looks at an RGB image and a thermal image and writes a short plan of simple sub-tasks. A **VLA executor** (a $\pi_0$ model fine-tuned with LoRA) then carries out one sub-task at a time and says when it has finished. Thermal data only enters the policy as an extra camera image, and the planner sees it too.

The authors argue that no large thermal datasets exist, so teaching one end-to-end policy a long thermal task is data-hungry, while short sub-tasks can be learned from 50 demonstrations each.

## Maths you need first

**Linear normalisation and quantisation.** To turn a temperature $T$ into an 8-bit grey value for a range $[T_{\min},T_{\max}]$:

$$
g=\operatorname{round}\!\Big(255\cdot\frac{T-T_{\min}}{T_{\max}-T_{\min}}\Big).
$$

> Tiny example with the paper's range $[20,35]$ degrees C. $T=30$ gives $255\cdot\frac{10}{15}=170$. $T=21.5$ (the average room temperature in the paper) gives $255\cdot0.1\approx26$. A value outside the range (the cold Coke is 15 to 18 degrees C) would give a negative number, so it must be clipped to $0$. The paper does not describe clipping; that is my reading.

**Pseudo-colour palette.** The 8-bit grey value indexes a colour table. The paper uses INFERNO: dark purple for low values, bright yellowish white for high ones, so a frozen RGB-trained image encoder sees something resembling a colour image.

**Success of a chain.** If steps succeed independently with rates $p_1,\dots,p_n$, finishing every step has probability $\prod_i p_i$. This is my arithmetic, and independence is an assumption.

> Tiny example: Task 1 with the ThermoAct sub-task rates from Table II ($0.9,\,0.9,\,0.7,\,0.7$) gives $0.9\cdot0.9\cdot0.7\cdot0.7\approx0.40$, although the *average* of those four is $0.80$. The paper reports the average, not the end-to-end rate, and says so explicitly.

**Mean and spread.** A "$\pm$" value is a standard deviation of the numbers in the average. Sub-task rates $40,100,70,80$ have mean $72.5$ and sample standard deviation $25.0$, which is the "72.5 $\pm$ 25.0" in Task 1 of the table. So the $\pm$ here is the spread across sub-tasks, not a measure of trial-to-trial noise (my reading, checked by this calculation and by $50,30,50\mapsto 43.3\pm11.5$ in Table I).

**Trials.** With 10 trials per sub-task, one trial is 10 percentage points. Differences of 10 points are a single trial.

## The method, step by step

1. **Hardware.** A Kinova Gen3 Lite arm, two RGB-D cameras (RealSense D435 and L515) and a ThermoEye TMC256B thermal camera. The RGB-only baseline uses the D435 as the wrist camera and the L515's RGB stream as the external camera. The thermal model, called TaVLA in the text, uses the D435 as the wrist camera and the thermal camera as the **external** camera, so the thermal image replaces the external RGB view rather than being added to it. All experiments ran at 20 to 35 degrees C, with an average indoor temperature of 21.5 degrees C.
2. **Thermal preprocessing.** The raw $256\times192$ thermal frame is linearly normalised to $20$ to $35$ degrees C, quantised to 8 bits and coloured with INFERNO. It is passed to the models as a $256\times256\times3$ image.
3. **Executor data.** 50 demonstrations per task, with object position and orientation varied. Cameras synchronised at 15 Hz. State is a 7-vector (six joint angles plus gripper). Action is an 8-vector (six target joint angles, gripper, and a **done flag** marked during collection). For Task 1 the 50 episodes total 49,343 frames (about 55 minutes), and the thermal-dependent sub-tasks such as "pick up warm water from the floor" take 14,767 frames (about 16 minutes, about 30%).
4. **Executor.** Based on $\pi_0$ and fine-tuned with LoRA. At each control cycle (10 Hz) the observation is $o_t=\{V^{e}_t,V^{w}_t,s_t,\tau\}$: external (thermal) image, wrist RGB image, state $s_t\in\mathbb R^7$ and the sub-task text $\tau$. The output is $a_t=(\theta^{(1)}_t,\dots,\theta^{(6)}_t,g_t,d_t)$ with the done flag $d_t$.
5. **Hand-off.** When the executor predicts $d_t$, the system moves to the next sub-task, giving the executor the next instruction from the planner as a new prompt.
6. **Planner.** Gemini 2.0 Flash receives the user task, a thermal image, a wrist RGB image and a guideline prompt built from a Role, Environment instructions, an Output format and an Output example. It returns an analysis of the scene and a list of sub-tasks chosen from predefined candidates in a standard format (for example "pick up [coke] from [floor]").
7. **Adaptive plans.** In Task 2 the planner reads the thermal image. If the Coke on the floor is cold it outputs "pick up the coke, place it on the right of the empty plate". If it looks room temperature it adds the ice-maker sub-tasks (press the button, pick up the ice cup, place it) and serves the cup of ice with the Coke.

![[figures/ta-hierarchy.svg]]

**The five tasks.** (1) Bring warm water (cup at 28 to 32 degrees C) and an apple. (2) Give me a cold Coke (15 to 18 degrees C), five trials for each of the two conditions. (3) Select the appropriate cup for each object (tea bag into warm water, lemon into the Coke cup). (4) Pick the overheated battery out of three on a conveyor belt. (5) Tidy the power strip area and turn off a hot hair straightener if one is on. Tasks 1 to 3 are everyday tasks, tasks 4 and 5 are safety tasks. Each sub-task has $N=10$ trials.

## Key results

**Experiment 1, amount of fine-tuning data (Table I).**

| Episodes per task | 30 | 50 | 70 |
|---|---|---|---|
| RGB-RGB (the "pick apple" task) | 60.0% | 80.0% | 90.0% |
| Ours, RGB-T (mean over apple, warmest cup, turn off straightener) | $43.3\pm11.5$% | $83.3\pm5.8$% | $86.7\pm5.8$% |

The two rows are not the same set of tasks, so they are not a like-for-like comparison (my reading of the table labels and the text). The text reports the RGB-T numbers per task: apple $50\to80\%$ at 30 and 50 episodes, warmest cup $30\to90\%$, straightener $50\to90\%$ at 70 episodes. The authors conclude that thermal input does not cause significant degradation on a non-thermal task and that results level off after about 50 episodes, so they use 50 for the rest.

**Experiment 2 and 3, per-task averages (Table II).** Mean over the sub-tasks of each task, $N=10$ per sub-task:

| Task | Flat VLA | RGB-RGB | Ours (RGB-T) |
|---|---|---|---|
| 1 warm water and apple | 0.0 | 72.5 | 80.0 |
| 2 cold Coke | 10.0 | 68.0 | 74.0 |
| 3 select the cup | 0.0 | 70.0 | 80.0 |
| 4 overheated battery | 80.0 | 30.0 | 80.0 |
| 5 power strip | 0.0 | 56.7 | 70.0 |
| overall (mean of the five) | $18.0\pm34.9$ | $59.4\pm17.1$ | $76.8\pm4.6$ |

![[figures/ta-task-averages.svg]]

- **Thermal-related sub-tasks** (Fig. 5): RGB-T averages 82% against 42% for RGB-RGB. I checked this against Table II: the five sub-tasks (pick warm water, pick Coke, pour into cup, pick battery, turn off straightener) give $(90+90+60+80+90)/5=82$ and $(40+70+40+30+30)/5=42$. The text elsewhere says 83.3% for tasks with thermal cues, which matches the 50-episode Table I figure rather than this one.
- **Biggest single gaps.** Battery pick: 80% against 30%. Turn off the hair straightener: 90% against 30%.
- **Flat VLA is near zero** on every long task (0 to 10%). The one exception, 80% on Task 4, is a task with a single sub-task, so there is nothing to decompose. The authors conclude that decomposition is what makes long thermal tasks learnable under limited data.
- **Slight loss on non-thermal sub-tasks.** For example "place the apple on the plate" is 80% (RGB-RGB) against 70% (RGB-T). The authors suggest the external thermal view gives worse depth information for picking and placing than the external RGB-D camera, so the model may rely on the external camera for depth.
- **Planner reasoning.** In Task 2 the planner reads the thermal image and decides whether to fetch an ice cup, which the authors call less direct thermal reasoning.

## Limits

- **Averages are over sub-tasks, not end-to-end.** The paper says the average signifies the mean across sub-tasks, "distinct from the end-to-end task completion rate". A chain of sub-tasks is harder than any one of them, as the product example above shows.
- 10 trials per sub-task, one robot, one executor (a LoRA-tuned $\pi_0$), five tasks, no per-frame noise or dropout tests on thermal. Temperatures in the experiments stay within 20 to 35 degrees C.
- **Thermal replaces the external RGB view, so depth and height cues are lost.** The authors saw the arm hover above low objects and need several grasp attempts. They say a thermal camera alone may not be sufficient for comprehensive perception. Task 3 failures came from the wrist camera's view when the scoop was gripped by its back.
- The planner uses a fixed prompt with predefined sub-task candidates. No test shows what happens when the thermal image is wrong or missing.
- Internal inconsistency to be aware of: 82% (Fig. 5) against 83.3% (text on thermal tasks).
- Future work in the paper: a fusion strategy that adjusts modality contributions dynamically depending on the task, extra depth input, and larger datasets with more objects and temperatures.

## How it relates to the FYP

- **The paper names the FYP's gap itself.** Its first future-work item is "a fusion strategy that dynamically adjusts modality contributions". A learned per-frame reliability gate is one such strategy.
- **Evidence that hard swapping a view has a cost.** Replacing the external RGB camera with thermal gave small drops on non-thermal sub-tasks and failures at low heights. A gate that keeps both RGB and thermal available, and scales each, avoids that choice. This is my reading, not a result in the paper.
- **A different layer from the FYP.** ThermoAct does thermal reasoning at the planner and uses thermal as a plain camera in the executor. The FYP puts the gating inside the end-to-end policy, so ThermoAct is a hierarchical baseline rather than a competitor for the gate. If the FYP ever adds a planner, the gate scores could be handed to it.
- **Reportable numbers to compare against.** 50 demonstrations per task, 10 trials per sub-task. If the FYP uses similarly small budgets, it should report that one trial is 10 points.
- **Caution for tables.** Do not average sub-tasks and call it task success. The FYP tables should say which one they report.
- **Robot variety.** ThermoAct uses a Kinova arm only. Nothing here covers transfer between robots.
