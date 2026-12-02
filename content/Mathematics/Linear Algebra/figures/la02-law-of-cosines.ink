# LA 02: u and v drawn tail to tail with angle theta between them. The third side joins
# their tips and is u - v; the law of cosines applied to this triangle gives u.v = |u||v|cos theta.
size 3.0 2.2
axes none
arrow 0,0 to 3.2,0.6
arrow 0,0 to 1.1,2.4
arrow 1.1,2.4 to 3.2,0.6 dashed
angle at 0,0 from 3.2,0.6 to 1.1,2.4 "$\theta$"
label "$u$" at 1.7,0.3 below
label "$v$" at 0.5,1.3 left
label "$u-v$" at 2.25,1.55 right
