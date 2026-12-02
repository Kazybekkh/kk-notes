# ThermoAct (Figs. 1-2, Sec. IV): a VLM planner (Gemini 2.0 Flash) reads the thermal image, the wrist RGB image and a guideline prompt and splits the user task into sub-tasks.
# A pi0-based VLA executor (LoRA, 10 Hz) takes thermal image, wrist RGB, 7-D state and the current sub-task and outputs six joint targets, a gripper value and a done flag.
size 7.8 4.8
window x 0..15.6 y 0..9.6
axes none
polygon 0,5.4 2.6,5.4 2.6,6.8 0,6.8
label "user task," at 1.3,6.37
label "e.g. give me" at 1.3,5.97
label "a cold Coke" at 1.3,5.57
polygon 3.4,4.9 7.6,4.9 7.6,7.3 3.4,7.3 filled
label "VLM planner" at 5.5,6.57
label "(Gemini 2.0 Flash)" at 5.5,6.17
label "reads thermal + wrist" at 5.5,5.77
label "RGB + guideline prompt" at 5.5,5.37
arrow 2.6,6.1 to 3.4,6.1
polygon 8.4,5 11.4,5 11.4,7.2 8.4,7.2
label "sub-task" at 9.9,6.57
label "prompts, e.g." at 9.9,6.17
label "pick up [coke]" at 9.9,5.77
label "from [floor]" at 9.9,5.37
arrow 7.6,6.1 to 8.4,6.1
polygon 12.2,5 15.2,5 15.2,7.2 12.2,7.2 filled
label "VLA executor" at 13.7,6.37
label "($\pi_0$-based," at 13.7,5.97
label "LoRA fine-tuned)" at 13.7,5.57
arrow 11.4,6.1 to 12.2,6.1
polygon 12.2,7.9 15.2,7.9 15.2,9.5 12.2,9.5
label "thermal, wrist RGB," at 13.7,8.77
label "state $s_t\in\mathbb{R}^7$" at 13.7,8.37
arrow 13.7,7.9 to 13.7,7.2
polygon 12.2,1.4 15.2,1.4 15.2,3.5 12.2,3.5
label "action: 6 joint" at 13.7,2.72
label "targets, gripper," at 13.7,2.32
label "done flag $d_t$" at 13.7,1.92
arrow 13.7,5 to 13.7,3.5
line 12.2,2.45 to 9.9,2.45 dashed
arrow 9.9,2.45 to 9.9,5 dashed
label "done: next sub-task prompt" at 9.9,1.65
