# LA 03: the gallery of 2-D maps applied to the unit square (dashed). Grey: the image of the
# square. Solid arrow: where e1 lands; dashed arrow: where e2 lands; dot: the origin. The projection flattens
# the square onto a segment of the x-axis.
size 5.4 4.0
axes none
polygon 0,0 1,0 1,1 0,1 dashed
polygon 0,0 2,0 2,3 0,3 filled
arrow 0,0 to 2,0
arrow 0,0 to 0,3 dashed
point 0,0
label "scale (2,3)" at 0.6,-1.6 below
polygon 5,0 6,0 6,1 5,1 dashed
polygon 5,0 5,1 4,1 4,0 filled
arrow 5,0 to 5,1
arrow 5,0 to 4,0 dashed
point 5,0
label "rotate $90^\circ$" at 5.6,-1.6 below
polygon 10,0 11,0 11,1 10,1 dashed
polygon 10,0 11,0 11,-1 10,-1 filled
arrow 10,0 to 11,0
arrow 10,0 to 10,-1 dashed
point 10,0
label "reflect in $x$-axis" at 10.6,-1.6 below
polygon 0,-5.6 1,-5.6 1,-4.6 0,-4.6 dashed
polygon 0,-5.6 0,-4.6 1,-4.6 1,-5.6 filled
arrow 0,-5.6 to 0,-4.6
arrow 0,-5.6 to 1,-5.6 dashed
point 0,-5.6
label "reflect in $y=x$" at 0.6,-7.2 below
polygon 5,-5.6 6,-5.6 6,-4.6 5,-4.6 dashed
polygon 5,-5.6 6,-5.6 7,-4.6 6,-4.6 filled
arrow 5,-5.6 to 6,-5.6
arrow 5,-5.6 to 6,-4.6 dashed
point 5,-5.6
label "shear" at 5.6,-7.2 below
polygon 10,-5.6 11,-5.6 11,-4.6 10,-4.6 dashed
line 10,-5.6 to 11,-5.6
arrow 10,-5.6 to 11,-5.6
point 10,-5.6
point 10,-5.6
label "project onto $x$-axis" at 10.6,-7.2 below
