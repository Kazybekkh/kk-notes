# LA 09: worked example 9.1. S = [[2,1],[1,2]] maps the unit circle (dashed) to an ellipse
# stretched by 3 along the eigenvector (1,1) and left unchanged along (1,-1).
size 3.0 3.0
window x -2.6..2.6 y -2.6..2.6
aspect equal
curve x = cos(t), y = sin(t) for t 0..2*pi dashed
curve x = 2*cos(t)+sin(t), y = cos(t)+2*sin(t) for t 0..2*pi
arrow 0,0 to 2.12132,2.12132
arrow 0,0 to 0.70711,-0.70711
label "$3q_1$" at 2.12,2.12 right
label "$q_2$" at 0.70711,-0.70711 right
