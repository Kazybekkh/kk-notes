# HEARTH Eqs. (1)-(2): T_{a<-b} maps coordinates from frame b to frame a. T_{th<-rgb} is calibrated, T_{W<-rgb} comes from the RGB reconstruction,
# and T_{W<-th} = T_{W<-rgb} (T_{th<-rgb})^{-1} is derived. The arrow points from the frame whose coordinates go in to the frame whose coordinates come out.
size 4.6 3.4
axes none
node rgb at 0,0 "$\mathrm{rgb}$"
node th at 4,0 "$\mathrm{th}$"
node w at 2,2.6 "$W$"
edge rgb -> w "$T_{W\leftarrow\mathrm{rgb}}$" swap
edge rgb -> th "$T_{\mathrm{th}\leftarrow\mathrm{rgb}}$"
edge th -> w "$T_{W\leftarrow\mathrm{th}}$" dashed swap
label "reconstruction" at 0.5,1.5 left
label "calibration" at 2,-0.5 below
label "derived (dashed)" at 3.5,1.5 right
