# PS 06: a joint density p(x, y) is a surface over the plane; probabilities
# are volumes under it. (Shown: a standard bivariate normal, up to scale.)
size 3.4 2.8
window x -3.2..3.2 y -3.2..3.2 z 0..1.25
view elev=24 azim=-55
surface z = exp(-(x^2+y^2)/2) over x -3..3 y -3..3 mesh=24
