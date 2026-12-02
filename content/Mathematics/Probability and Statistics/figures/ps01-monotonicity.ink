# PS 01: if A is a subset of B, then B = A plus the disjoint piece B \ A,
# so P(A) <= P(B)
size 2.8 2.0
polygon -1.9,-1.3 1.9,-1.3 1.9,1.3 -1.9,1.3
circle 0,0 r=1.1 filled
circle -0.35,-0.1 r=0.5 filled
label "$A$" at -0.35,-0.25
label "$B \setminus A$" at 0.45,0.15
label "$B$" at 0.85,0.85 right
label "$\Omega$" at -1.75,-1.05 right
