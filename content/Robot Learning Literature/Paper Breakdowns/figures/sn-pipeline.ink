# Safe-Night VLA (Sec. III): RGB, thermal (pseudo-colour) and depth (Turbo colormap) go to a frozen VLM as separate image tokens; only the VLM projector and the DiT action head are trained.
# The 7-D action (6-D EE delta pose + binary gripper) passes through a joint-space CBF-QP safety filter before execution.
size 8.2 4.6
window x 0..16.4 y 0..9.2
axes none
polygon 0,7.6 2.9,7.6 2.9,8.6 0,8.6
label "RGB image" at 1.45,7.97
arrow 2.9,8.1 to 3.6,8.1
polygon 0,6.3 2.9,6.3 2.9,7.3 0,7.3
label "thermal image" at 1.45,6.87
label "(pseudo-colour)" at 1.45,6.47
arrow 2.9,6.8 to 3.6,6.8
polygon 0,5 2.9,5 2.9,6 0,6
label "depth image" at 1.45,5.57
label "(Turbo colormap)" at 1.45,5.17
arrow 2.9,5.5 to 3.6,5.5
polygon 0,3.7 2.9,3.7 2.9,4.7 0,4.7
label "language" at 1.45,4.27
label "instruction" at 1.45,3.87
arrow 2.9,4.2 to 3.6,4.2
polygon 3.6,3.4 8,3.4 8,8.7 3.6,8.7
label "frozen VLM" at 5.8,6.72
label "(EAGLE 2.5):" at 5.8,6.32
label "SigLIP-2 + Qwen3-1.7B" at 5.8,5.92
label "" at 5.8,5.52
label "image tokens + text" at 5.8,5.12
arrow 8,6.05 to 8.8,6.05
polygon 8.8,5 13.2,5 13.2,7.1 8.8,7.1 filled
label "trained: VLM projector" at 11,6.32
label "+ DiT action head" at 11,5.92
label "(flow matching)" at 11,5.52
arrow 11,5 to 11,3.9
label "6-D EE delta pose, gripper" at 11.2,4.45 right
polygon 8.8,2.4 13.2,2.4 13.2,3.9 8.8,3.9
label "CBF-QP safety filter" at 11,3.22
label "(joint space)" at 11,2.82
arrow 11,2.4 to 11,1.4
polygon 8.8,0.3 13.2,0.3 13.2,1.4 8.8,1.4
label "safe joint displacement" at 11,0.92
label "$\Delta q^{\mathrm{safe}}$" at 11,0.52
