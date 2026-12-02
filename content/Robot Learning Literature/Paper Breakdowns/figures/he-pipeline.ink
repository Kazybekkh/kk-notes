# HEARTH (Secs. III-V): paired RGB-thermal views of each object state are calibrated, the RGB reconstruction poses are transferred to the thermal camera, temperatures are projected onto the mesh as a UV map,
# and the resulting thermal textures are rendered in LIBERO-derived tasks used to fine-tune pi0.5 (1,200 demonstrations).
size 8 4.3
window x 0..16 y 0..8.6
axes none
polygon 0,5.7 3.4,5.7 3.4,7.6 0,7.6
label "90 objects," at 1.7,7.12
label "145 object states," at 1.7,6.72
label "30 RGB + thermal" at 1.7,6.32
label "views per state" at 1.7,5.92
polygon 4.2,5.7 7.6,5.7 7.6,7.6 4.2,7.6
label "calibrate cameras" at 5.9,6.92
label "(circle-grid target):" at 5.9,6.52
label "$T_{\mathrm{th}\leftarrow\mathrm{rgb}}$" at 5.9,6.12
polygon 8.4,5.7 11.8,5.7 11.8,7.6 8.4,7.6
label "reconstruct mesh" at 10.1,6.92
label "from RGB views:" at 10.1,6.52
label "poses $T_{W\leftarrow\mathrm{rgb}}$" at 10.1,6.12
polygon 12.6,5.7 16,5.7 16,7.6 12.6,7.6
label "transfer poses to the" at 14.3,6.92
label "thermal camera," at 14.3,6.52
label "then refine by hand" at 14.3,6.12
arrow 3.4,6.65 to 4.2,6.65
arrow 7.6,6.65 to 8.4,6.65
arrow 11.8,6.65 to 12.6,6.65
line 14.3,5.7 to 14.3,4.5
line 14.3,4.5 to 1.7,4.5
arrow 1.7,4.5 to 1.7,3.3
polygon 0,1.4 3.4,1.4 3.4,3.3 0,3.3
label "project temperatures" at 1.7,2.82
label "onto the mesh as a" at 1.7,2.42
label "UV map; max taken" at 1.7,2.02
label "across views" at 1.7,1.62
polygon 4.2,1.4 7.6,1.4 7.6,3.3 4.2,3.3
label "thermal texture" at 5.9,2.62
label "(Turbo, 10 to 60 $^\circ$C)" at 5.9,2.22
label "for simulation" at 5.9,1.82
polygon 8.4,1.4 11.8,1.4 11.8,3.3 8.4,3.3
label "3 LIBERO-derived" at 10.1,2.62
label "tasks, 1,200 demos" at 10.1,2.22
label "(render thermal view)" at 10.1,1.82
polygon 12.6,1.4 16,1.4 16,3.3 12.6,3.3 filled
label "fine-tune $\pi_{0.5}$," at 14.3,2.62
label "with and without" at 14.3,2.22
label "the thermal view" at 14.3,1.82
arrow 3.4,2.35 to 4.2,2.35
arrow 7.6,2.35 to 8.4,2.35
arrow 11.8,2.35 to 12.6,2.35
