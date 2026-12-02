# PS 01: A u B splits into three disjoint pieces; P(A) + P(B) counts the
# overlap twice (it is shaded twice)
size 3.4 2.1
polygon -1.6,-1.35 2.8,-1.35 2.8,1.35 -1.6,1.35
circle 0,0 r=1 filled
circle 1.2,0 r=1 filled
label "$A \setminus B$" at -0.4,-0.2
label "$A \cap B$" at 0.6,-0.2
label "$B \setminus A$" at 1.6,-0.2
label "$A$" at -0.78,0.88 left
label "$B$" at 1.98,0.88 right
label "$\Omega$" at -1.42,-1.1 right
