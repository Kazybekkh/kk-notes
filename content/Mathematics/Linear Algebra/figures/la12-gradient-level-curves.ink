# LA 12: level curves f = 1, 4, 9 of f = x1^2 + 3 x1 x2 + 5 x2^2 (example 12.1). At (1,1) (dot), on f = 9,
# the gradient (5,13) (arrow, drawn at 1/10 scale) is perpendicular to the level curve; the dashed
# right-angle mark shows it is perpendicular to the curve's tangent, the direction of zero change.
size 3.2 2.8
window x -4.2..4.2 y -2.0..2.6
aspect equal
axes none
line -4.1,0 to 4.1,0
line 0,-1.9 to 0,2.5
curve x = -1.34164*cos(t)+0.13484*sin(t), y = 0.44721*cos(t)+0.40452*sin(t) for t 0..2*pi
curve x = -2.68328*cos(t)+0.26968*sin(t), y = 0.89443*cos(t)+0.80904*sin(t) for t 0..2*pi
curve x = -4.02492*cos(t)+0.40452*sin(t), y = 1.34164*cos(t)+1.21356*sin(t) for t 0..2*pi
point 1,1
arrow 1,1 to 1.5,2.3
angle at 1,1 from 2.3,0.5 to 1.5,2.3 right
label "$\nabla f$" at 1.5,2.3 right
