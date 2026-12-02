# QMF Eq. (13): Energy = -T log sum_k exp(f_k / T). Example with K = 3 classes, T = 1.
# Confident logits (4, 0, 0): energy -4.04. Uniform logits (0, 0, 0): energy -1.10. Higher energy means a more uniform prediction, i.e. more uncertainty.
size 6 3.5
window x 0..12 y 0..7
axes none
arrow 0.6,1.6 to 5.2,1.6
polygon 1.3,1.6 2.2,1.6 2.2,3.8 1.3,3.8 filled
label "$4$" at 1.75,3.85
label "$f_1$" at 1.75,1.3 below
label "$0$" at 3.05,1.65
label "$f_2$" at 3.05,1.3 below
label "$0$" at 4.35,1.65
label "$f_3$" at 4.35,1.3 below
label "confident prediction" at 2.9,5.3
label "$E = -4.04$" at 2.9,4.8
arrow 6.8,1.6 to 11.4,1.6
label "$0$" at 7.95,1.65
label "$f_1$" at 7.95,1.3 below
label "$0$" at 9.25,1.65
label "$f_2$" at 9.25,1.3 below
label "$0$" at 10.55,1.65
label "$f_3$" at 10.55,1.3 below
label "uniform prediction" at 9.1,5.3
label "$E = -1.10$" at 9.1,4.8
label "$E=-T\log\sum_k e^{f_k/T}$, here $T=1$, logits $f_1,f_2,f_3$" at 6,6.2
