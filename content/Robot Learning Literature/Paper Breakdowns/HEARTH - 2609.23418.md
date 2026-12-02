# HEARTH: an object-centric RGB, thermal and 3D dataset

**Paper:** [arXiv abstract](https://arxiv.org/abs/2609.23418) | [PDF](https://arxiv.org/pdf/2609.23418)  
**Authors:** Yuning Su, BoRui Li, Yonghao Shi, Bofei Liu, Xing-Dong Yang (Simon Fraser University; arXiv v1, 20 Sep 2026)  
**Back to:** [[Paper Breakdowns Index]] | **Start with:** [[Robot Learning Primer]] | **Related:** [[Thermo-VLA - 2611.11981]], [[ThermoAct - 2603.25044]], [[pi0 - 2410.24164]]

Every claim below comes from the PDF text. Lines marked "my reading" or "my arithmetic" are mine. The dataset is stated to be "released upon acceptance", so I could not look at it.

## In plain words

HEARTH is a collection of 90 real household objects (5 each of 18 categories, such as cups, cans, kettles, phones and sponges). Each was scanned with an RGB camera and a thermal camera on a rigid bracket, at room temperature (about 22 degrees C) and, for 55 of them, in a second state (chilled, filled with hot water, or warmed by use). That makes 145 captured object states. The authors reconstruct each object as a 3D mesh and **paint the measured temperatures onto the mesh**, so a simulator can render the same object in RGB and as a thermal image.

To show the assets are useful, they build three LIBERO-based pick-and-place tasks with a Franka Panda in simulation, collect 1,200 scripted demonstrations, and fine-tune $\pi_{0.5}$ twice: once with RGB only and once with an extra thermal image. When two cups or cans look identical and differ only in temperature, thermal input lifts success from 35% to 75%.

## Maths you need first

**Rigid transform.** A rotation $R$ and translation $t$ move a 3D point from one camera's frame to another's: $X_{\text{th}}=RX_{\text{rgb}}+t$. This is eq. (1) in the paper, with the notation $T_{a\leftarrow b}$ for "maps coordinates from frame $b$ to frame $a$".

> Tiny example. $R$ rotates 90 degrees about the vertical axis, $R=\begin{pmatrix}0&-1&0\\1&0&0\\0&0&1\end{pmatrix}$, $t=(0.05,0,0)$ m, $X_{\text{rgb}}=(0.1,0.2,0.3)$. Then $X_{\text{th}}=(-0.2+0.05,\ 0.1,\ 0.3)=(-0.15,\ 0.1,\ 0.3)$.

**Composing and inverting transforms.** If $T_{W\leftarrow\text{rgb}}$ maps RGB-camera coordinates to the world, and $T_{\text{th}\leftarrow\text{rgb}}$ maps RGB to thermal coordinates, then thermal-to-world is

$$
T_{W\leftarrow\text{th}}=T_{W\leftarrow\text{rgb}}\;T_{\text{th}\leftarrow\text{rgb}}^{-1}.
$$

> Tiny example, translations only. If the RGB camera sits at $(1,0,0)$ in the world, and the RGB camera's origin has coordinates $(0.05,0,0)$ in the thermal frame, then the thermal camera sits at $(0.95,0,0)$ in the world. Rotations make this less obvious, which is why the formula is used.

![[figures/he-frames.svg]]

**Pinhole projection.** A point $(x,y,z)$ in the camera frame lands at pixel $u=f\,x/z+c_x$, $v=f\,y/z+c_y$. The paper uses the calibrated intrinsics $K_{\text{th}}$ and a distortion model $D_{\text{th}}$ in its projection function $\pi$.

> Tiny example with made-up numbers: $f=200$ px, $c_x=128$ px (half of the 256 px width), $x=0.1$ m, $z=0.5$ m gives $u=200\cdot0.2+128=168$.

**Zhang's calibration and reprojection error.** Photograph a known grid from several angles, find the grid centres, and solve for the camera parameters. The **RMS reprojection error** is $\sqrt{\tfrac1n\sum_i e_i^2}$ over the pixel errors $e_i$ of the re-projected centres.

> Tiny example: two centres with errors $0.2$ px and $0.4$ px give $\sqrt{(0.04+0.16)/2}\approx0.32$ px. The paper reports $0.3$ px for the RGB to thermal stereo calibration.

**Bilinear weights and maximum over views.** A thermal pixel that falls between UV-map texels $q$ is shared among them with weights $w_{pq}$ that sum to one, and each view gives a weighted average $\Phi^{(v)}$ at that texel. Across views the paper keeps the **maximum**, not the mean:

$$
T(q)=\max_{v}\ \frac{\sum_{p\in V_v}w_{pq}\,\Phi^{(v)}[p]}{\sum_{p\in V_v}w_{pq}} .
$$

> Tiny example: weights $0.75,0.25$ on readings $30$ and $34$ degrees C give $31$ degrees C for that view. If three views give $31$, $35$ and $29$ at a texel, the stored value is $35$, not the mean $31.7$. The authors say the result is an upper envelope of the observations.

**Colour scale.** Thermal textures use the Turbo colormap over a fixed range of 10 to 60 degrees C. A temperature $T$ lands at fraction $(T-10)/50$ of the scale.

> Tiny example: room temperature $22$ degrees C is at $0.24$, and a $60$ degree kettle is at the top, $1.0$.

**Success rates with 20 episodes.** One episode is 5 points. The standard error of a 75% rate over 20 episodes is about $\sqrt{0.75\cdot0.25/20}\approx0.10$ (my arithmetic).

## The method, step by step

1. **Capture rig.** An ORBBEC Femto Bolt (RGB stream) and a HIKMICRO Mini2 thermal camera on a rigid bracket, triggered together. Each view stores a $1920\times1080$ RGB image, a $640\times576$ depth map (used to recover scale), and the radiometric **apparent temperature** of every pixel as a $256\times192$ matrix.
2. **Views.** For each object state: 10 evenly spaced views over a full turntable turn, at each of 3 camera elevations, so 30 RGB-thermal pairs and about five minutes per scan. Heated states are restored by refilling hot water or running the device again.
3. **Calibration target.** Visible-light targets gave weak features in thermal images, so the target is a white wooden plate with 84 circular holes in front of a black velvet backing warmed by an infrared lamp. The holes show up in both cameras.
4. **Calibration.** Thermal intrinsics and distortion from 27 grid frames at native $256\times192$. RGB intrinsics from the factory. Stereo calibration on 24 pairs gives $R,t$ from RGB to thermal with 0.3 px RMS reprojection error.
5. **Geometry.** Reconstruct each instance from its RGB views with MV-SAM3D and export a GLB mesh with UV coordinates and an RGB texture. For two-state instances all 60 views are posed jointly so both states share one mesh. Metric scale comes from comparing rendered mesh depth with the recorded depth maps.
6. **Pose transfer.** Thermal images have too little texture for structure-from-motion, so each thermal view's world pose is $T^{(v)}_{W\leftarrow\text{th}}=T^{(v)}_{W\leftarrow\text{rgb}}T_{\text{th}\leftarrow\text{rgb}}^{-1}$. It is then **manually refined** by overlaying the projected mesh on the thermal image.
7. **Temperature to texture.** For a mesh point $X$ in the reconstruction frame, $x_{\text{th}}=\big(T^{(v)}_{W\leftarrow\text{th}}\big)^{-1}\bar X$ (first three components), then $u^{(v)}=\pi(K_{\text{th}},D_{\text{th}},x_{\text{th}})$ and $\tau^{(v)}(X)=\Phi^{(v)}\big(u^{(v)}\big)$. The paper rasterises the mesh from each thermal pose at $256\times192$ with a depth buffer and back-face culling, splats values into a $1024\times1024$ UV map with bilinear weights, and takes the maximum across views. Missing texels are filled from the nearest observed texel in the same UV region, and a validity mask records measured, filled and unobserved texels.
8. **What is stored.** Floating-point temperature maps in degrees C, the validity mask, Turbo-coloured thermal textures (PNG), per-view refined poses, calibration, scale factor and a manifest. The 4,350 RGB-thermal pairs are $145\times30$.

![[figures/he-pipeline.svg]]

**The three evaluation tasks** (pick up the target and place it on a mat; Panda arm, parallel-jaw gripper, operational-space controller):

| Task | Scene | Candidates | Instruction targets |
|---|---|---|---|
| H1 | study table | identical white cups, hot and room temperature | hot cup / normal cup |
| H2 | kitchen | identical cans, iced and room temperature | iced can / normal can |
| H3 | kitchen | phone and sponge, both hot | hot phone / hot sponge |

In H1 and H2 the two candidates share geometry, texture, scale, mass and friction, so only thermal input can tell them apart. H3 asks for a category choice among objects that differ in shape and thermal image, so it does not isolate thermal recognition. Distractors are added (for example a hot kettle, an iced orange). Object positions vary within a $5\times5$ cm square.

**Data and training.** 200 training layouts per task and 2 instructions per layout gives 400 demonstrations per task and 1,200 in total, from a scripted expert that uses simulator state. Both conditions start from the same pretrained $\pi_{0.5}$ LIBERO checkpoint and fine-tune all parameters with the flow-matching objective for 10,000 updates (global batch 512 on H100s, seed 42). The policy sees front RGB, wrist RGB, front thermal, state and instruction. The **thermal image fills the otherwise masked third image slot**, the shared vision encoder processes each view separately, and the policy gets rendered pseudo-colour images, not numerical temperatures. In the RGB-only condition the thermal image is zeroed and its mask is disabled during training and inference.

## Key results

Success rate (%) over 20 evaluation episodes per task (10 per instruction), Table III:

| Task | Instruction 1 | Instruction 2 | With thermal | Without thermal |
|---|---|---|---|---|
| H1 | 80.0 / 30.0 | 70.0 / 40.0 | 75.0 | 35.0 |
| H2 | 70.0 / 40.0 | 80.0 / 30.0 | 75.0 | 35.0 |
| H3 | 90.0 / 100.0 | 100.0 / 100.0 | 95.0 | 100.0 |
| overall | | | 81.7 | 56.7 |

(In the instruction columns, the first number is with thermal and the second without.) The overall figures are the equal-weight mean over the three tasks, 60 episodes per policy: 49 of 60 against 34 of 60.

![[figures/he-thermal-ablation.svg]]

- **Thermal fixes thermal-state selection.** H1 and H2 each go from 35.0% to 75.0%, a gain of 40.0 points. All four instructions improve, including the ones asking for the room-temperature counterpart.
- **Category selection stays high.** H3 is 95.0% with thermal and 100.0% without, a one-episode difference. The authors say this does not show whether thermal input affects visual recognition in general.
- **Failures were not all selection errors.** In the failed H1 and H2 videos that were inspected, the robot chose the correct target every time. Those episodes failed because time ran out: the gripper did not close, or the object was carried to the mat and not released. The authors link this to difficulty learning grasp and release timing.
- **Their suggested reason for the remaining gap.** The VLM in $\pi_{0.5}$ has limited exposure to thermal imagery. They say a controlled pretraining study would be needed to test it.
- My arithmetic: 35% against 75% is 7 against 15 of 20, about 2.8 standard errors apart, so the thermal gain is clear. The 5-point H3 drop is one episode.

## Limits

- **Static temperatures.** The simulator keeps each object's temperature field fixed and models no heat transfer, contact heating or cooling.
- **Simulation only, one robot, same objects in training and evaluation.** Unseen objects and real robots are left for future work.
- **Apparent temperature.** Values are apparent surface temperatures. Calibration and refinement do not correct for emissivity, reflections or ambient changes.
- **Manual pose refinement** limits collection throughput. Larger objects and scene-level data are not covered.
- **The thermal input is a rendered pseudo-colour image.** The paper describes no sensor noise, saturation or dropped-frame model for it (my reading of what is described).
- **Dataset not yet released** ("upon acceptance").
- Small evaluation: 60 episodes per policy, and the paper states one training seed (42).

## How it relates to the FYP

- **A source of a thermal-VLA benchmark.** The assets plus LIBERO give identical-looking objects that differ only in temperature, which is exactly where a thermal gate has to open. Once released, it could host the FYP's simulated experiments. Until then it is a design to copy.
- **Its RGB-only baseline is a dropped-stream condition.** Zeroing the thermal image and disabling its mask is the same operation the FYP would use for a missing stream.
- **Its thermal input is clean.** Rendered textures with fixed temperatures give a best case for thermal. The FYP's gate needs corrupted thermal (flattened contrast, saturation, misaligned frames) to show anything, and HEARTH does not provide that. Corruptions would have to be added by the FYP on top of the rendered thermal view.
- **The third image slot.** Putting thermal in an existing, masked camera slot of $\pi_{0.5}$ is a minimal way to add a stream, and a per-camera gate would multiply tokens of that slot.
- **Failure analysis lesson.** Success can fail through grasp timing even when selection is right, so the FYP should record target selection separately from task success.
- **Across robots.** Everything here is on one simulated Panda. A cross-robot result with a thermal gate would go beyond what this paper shows.
