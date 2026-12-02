# PS 09: six noisy points. A degree-5 polynomial (solid) passes through every point,
# noise included, and swings between them; the least squares line (dashed) does not chase the noise.
size 3.6 2.3
window x -0.6..5.9 y -0.9..3.6
axes none
arrow -0.6,-0.6 to 5.835,-0.6
arrow -0.4,-0.9 to -0.4,3.555
label "$x$" at 5.835,-0.46793 above
label "$y$" at -0.25375,3.555 right
curve y = (0.3)*x^0+(6.20833)*x^1+(-9.70417)*x^2+(5.44167)*x^3+(-1.24583)*x^4+(0.1)*x^5 from -0.11 to 5.08
curve y = 0.31429+0.43429*x from -0.3 to 5.6 dashed
point 0,0.3
point 1,1.1
point 2,0.7
point 3,1.9
point 4,1.6
point 5,2.8
