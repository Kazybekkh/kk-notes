# Paper Breakdowns

Plain-words breakdowns of the five papers in Dr. Zhang's list that matter most for the FYP: a **learned per-frame RGB-thermal reliability gate** inside an end-to-end manipulation VLA, tested across robots. Each note follows the same layout, and every claim comes from the PDF text. Where a line is my own reading or arithmetic, the note says so.

**Back to:** [[Robot Learning Primer]] | **Related:** [[pi0 - 2410.24164]], [[LeRobot - 2602.22818]], [[Cross-Embodiment Transfer - 2607.27549]]

## The five notes

| Note | One line | Role for the FYP |
|---|---|---|
| [[Thermo-VLA - 2611.11981]] | $\pi_{0.5}$ with cold and hot thermal residuals added to the head RGB tokens, mixed by a text-conditioned softmax gate | Closest prior work. The note spells out how it differs from a per-frame reliability gate. |
| [[Safe-Night VLA - 2603.05754]] | GR00T with RGB, thermal and depth views, RGB-only augmentation, and a CBF-QP safety filter | Shows RGB collapsing in dim light while thermal stays clean, with no gate. |
| [[ThermoAct - 2603.25044]] | Gemini planner over a LoRA-tuned $\pi_0$ that takes thermal as its external camera | Hierarchical baseline. Its own future work asks for dynamic modality weighting. |
| [[HEARTH - 2609.23418]] | RGB-thermal-3D object dataset and three LIBERO tasks with 1,200 demonstrations | A way to build thermal simulation tasks. Thermal is clean there. |
| [[QMF - 2306.02050]] | Energy-based dynamic weights for decision-level fusion, with a generalisation bound | The theory for why a weight that falls on bad samples helps, and what to measure. |

## What each note contains

1. In plain words.
2. Maths you need first, with a tiny worked example for each idea.
3. The method, step by step.
4. Key results, with exact numbers from the paper.
5. Limits, those the authors state plus points visible in the paper.
6. How it relates to the FYP.

Figures are inkfig diagrams drawn from the paper's own numbers. Schematic ones say so in their source comments.

## Side by side

| | Thermo-VLA | Safe-Night VLA | ThermoAct | HEARTH | QMF |
|---|---|---|---|---|---|
| Robot | Unitree G1 (real) | Franka Panda arms (real) | Kinova Gen3 Lite (real) | Panda in LIBERO (sim) | none (classification) |
| Base model | $\pi_{0.5}$ | GR00T-N1.5-3B | $\pi_0$ with LoRA, plus Gemini 2.0 Flash planner | $\pi_{0.5}$ LIBERO checkpoint | ResNet and BERT classifiers |
| How thermal enters | cold and hot residual tokens added to head RGB tokens | pseudo-colour image as an extra view, plus depth | pseudo-colour image replaces the external RGB view | rendered pseudo-colour image in the masked third slot | not applicable |
| Weighting between streams | text-conditioned softmax over cold and hot, RGB always kept | none, fixed fusion | none | none | energy-based weight per modality and sample |
| Degradations tested | RGB colour and lighting shifts, small thermal targets | RGB dimmed, thermal untouched | none | none | Gaussian, blank or salt-and-pepper noise on 50% of modalities |
| Headline number | mean 0.86 against 0.675 on four thermal tasks | hot/cold bottle, dim light: 56% (full model) against 10% (RGB-T), no filter | sub-task mean 76.8% against 59.4% | 81.7% against 56.7% overall | +3.61 points over late fusion on NYU at $\epsilon=10$ |
| Trials per condition | 20 | 50 and 20 | 10 per sub-task | 20 per task | 10 seeds |

## What the five papers leave open

These statements cover only these five papers, not the whole literature.

- **Thermal is never degraded.** Safe-Night dims RGB only. Thermo-VLA changes RGB appearance. ThermoAct and HEARTH use clean thermal. No test flattens contrast, saturates the image or drops the stream.
- **No learned per-stream reliability score in a robot policy.** Thermo-VLA's gate chooses between cold and hot residuals and cannot lower the thermal total. QMF has per-sample weights but only for classification.
- **No cross-robot test of a thermal method.** Each robot paper uses one platform.
- **Small trial counts.** With 10 or 20 trials, one trial is 5 to 10 points. A table for the FYP should state the counts.
- **A usable evaluation idea from QMF.** Report the correlation between the gate score and the stream's loss, and compare against a fixed weight with the same mean.

## Numbers that differ inside a paper

- Thermo-VLA: the abstract says 0.78 on unseen settings, while its Table III gives 0.79 for unseen objects. 0.78 is the mean of 0.79, 0.76 and 0.79.
- ThermoAct: 82% (Fig. 5) against 83.3% (text) for thermal-cue tasks. Table I compares a one-task RGB-RGB row with a three-task RGB-T row.
- QMF: 55.81 (Table 2) against 55.60 (Table 1) for the same NYU setting, and the unimodal RGB and depth rows differ between Table 1 and Table 5.

## Not covered

Targeted Modality Dropout (2610.09566) and RA-SOD (2609.12622) are backup papers and have no breakdown here.
