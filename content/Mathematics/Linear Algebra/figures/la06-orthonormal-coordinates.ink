# LA 06: worked example 6.4. In the orthonormal basis q1 = (1,1)/sqrt2, q2 = (1,-1)/sqrt2,
# v = (3,1) has coordinates q1.v = 2 sqrt2 and q2.v = sqrt2: v = (2,2) + (1,-1).
size 3.0 2.4
window x -0.5..3.8 y -1.4..2.6
aspect equal
ticks x 1 2 3
ticks y -1 1
arrow 0,0 to 0.70711,0.70711
arrow 0,0 to 0.70711,-0.70711
arrow 0,0 to 2,2 dashed
arrow 2,2 to 3,1 dashed
arrow 0,0 to 3,1
label "$q_1$" at 0.55,0.85 left
label "$q_2$" at 0.70711,-0.70711 below
label "$2\sqrt{2}\,q_1$" at 1.7,2.1 left
label "$\sqrt{2}\,q_2$" at 2.55,1.6 right
label "$v=(3,1)$" at 3,1 right
