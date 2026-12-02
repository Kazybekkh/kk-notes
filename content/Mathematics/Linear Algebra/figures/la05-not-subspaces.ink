# LA 05: four sets in the plane that are not subspaces. 1: the line y = x + 1 misses the origin.
# 2: the first quadrant (shaded); -(1,1) leaves it. 3: the two axes together; (1,0) + (0,1) = (1,1)
# is on neither. 4: a circle.
size 5.6 1.8
axes none
line -1.5,0 to 1.5,0
line 0,-1.5 to 0,1.5
line -1.5,-0.5 to 0.5,1.5
point 0.0,0
label "$y=x+1$" at 0.0,-1.7 below
polygon 4.4,0 5.8,0 5.8,1.4 4.4,1.4 filled
line 2.9,0 to 5.9,0
line 4.4,-1.5 to 4.4,1.5
arrow 4.4,0 to 5.2,0.8
arrow 4.4,0 to 3.6,-0.8 dashed
label "first quadrant" at 4.4,-1.7 below
line 7.3,0 to 10.3,0
line 8.8,-1.5 to 8.8,1.5
arrow 8.8,0 to 9.7,0
arrow 8.8,0 to 8.8,0.9
arrow 8.8,0 to 9.7,0.9 dashed
label "two axes" at 8.8,-1.7 below
line 11.7,0 to 14.7,0
line 13.2,-1.5 to 13.2,1.5
circle 13.5,0.2 r=1
label "a circle" at 13.200000000000001,-1.7 below
