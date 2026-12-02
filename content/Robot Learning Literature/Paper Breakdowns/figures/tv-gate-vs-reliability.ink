# Left: Thermo-VLA gate [alpha, beta] = softmax(MLP(...)) so alpha + beta = 1: outputs lie on a line segment; alpha, beta weigh the cold and hot residuals.
# Right: one independent score per stream, here g_rgb and g_th in [0,1] (the FYP gate as drafted): every point of the square is reachable, including both low.
size 7.5 3.3
window x 0..15 y 0..6.6
axes none
arrow 1,1.4 to 5.7,1.4
arrow 1,1.4 to 1,6.1
label "$\alpha$" at 5.7,1.55
label "$\beta$" at 1.15,6.1 right
label "$0$" at 1,1.1 below
label "$1$" at 5,1.1 below
label "$0$" at 0.85,1.4 left
label "$1$" at 0.85,5.4 left
line 5,1.4 to 5,5.4 dashed
line 1,5.4 to 5,5.4 dashed
label "Thermo-VLA: softmax over cold, hot" at 3,6.3
line 1,5.4 to 5,1.4
point 1,5.4
point 5,1.4
point 3,3.4
label "$\alpha+\beta=1$" at 3.45,3.75 right
label "both near 0:" at 1.35,2.15 right
label "cannot happen" at 1.35,1.75 right
arrow 9.2,1.4 to 13.9,1.4
arrow 9.2,1.4 to 9.2,6.1
label "$g_{\mathrm{rgb}}$" at 13.9,1.55
label "$g_{\mathrm{th}}$" at 9.35,6.1 right
label "$0$" at 9.2,1.1 below
label "$1$" at 13.2,1.1 below
label "$0$" at 9.05,1.4 left
label "$1$" at 9.05,5.4 left
line 13.2,1.4 to 13.2,5.4 dashed
line 9.2,5.4 to 13.2,5.4 dashed
label "per-stream gate: one score per camera" at 11.2,6.3
polygon 9.2,1.4 13.2,1.4 13.2,5.4 9.2,5.4 filled
point 9.2,1.4
point 13.2,5.4
label "both distrusted" at 9.35,1.95 right
label "both trusted" at 13.05,5 left
