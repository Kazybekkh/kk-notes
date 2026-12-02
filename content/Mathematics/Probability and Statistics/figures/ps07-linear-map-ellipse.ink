# PS 07: worked example 7.3. x ~ N(0, I) has a round 1-sigma contour (left);
# y = Ax with A = [[2, 0], [1, 1]] has covariance [[4, 2], [2, 2]] (right).
size 4.6 2.2
axes none
aspect equal
arrow -2.6,0 to 2.6,0
arrow 0,-2.6 to 0,2.6
arrow 4.2,0 to 9.8,0
arrow 7,-2.6 to 7,2.6
circle 0,0 r=1
curve x = 7+1.9465*cos(t)-(0.45951)*sin(t), y = 0+1.203*cos(t)+0.7435*sin(t) for t 0..2*pi
line 2.9,0.5 to 3.9,0.5
arrow 3.4,0.5 to 3.9,0.5
label "$A$" at 3.4,0.6
label "$\mathcal{N}(0, I)$" at 0,-2.8 below
label "$\mathcal{N}(0, AA^{T})$" at 7,-2.8 below
