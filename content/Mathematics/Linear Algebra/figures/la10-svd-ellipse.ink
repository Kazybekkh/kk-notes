# LA 10: worked example 10.1, A = [[3,0],[4,5]]. Left: the unit circle with v1 = (1,1)/sqrt2 and
# v2 = (1,-1)/sqrt2. Right (same scale): its image, an ellipse with semi-axes sigma1 u1 (length 6.71,
# along (1,3)) and sigma2 u2 (length 2.24, along (3,-1)).
size 4.6 3.4
axes none
curve x = cos(t), y = sin(t) for t 0..2*pi
arrow 0,0 to 0.70711,0.70711
arrow 0,0 to 0.70711,-0.70711
point 0,0
label "$v_1$" at 0.70711,0.70711 above
label "$v_2$" at 0.70711,-0.70711 below
curve x = 5.2+3*cos(t), y = 4*cos(t)+5*sin(t) for t 0..2*pi
point 5.2,0
arrow 5.2,0 to 7.32132,6.36396
arrow 5.2,0 to 7.32132,-0.70711
label "$\sigma_1u_1$" at 7.32132,6.36396 right
label "$\sigma_2u_2$" at 7.32132,-0.70711 right
arrow 1.25,0.3 to 2.0,0.3
label "$A$" at 1.62,0.35 above
