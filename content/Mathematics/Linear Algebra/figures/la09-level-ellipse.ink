# LA 09: worked example 9.6. The level curve x^T S x = 1 for S = [[2,1],[1,2]]: short half-axis
# 1/sqrt3 = 0.58 along (1,1) (eigenvalue 3), long half-axis 1 along (1,-1) (eigenvalue 1).
size 2.8 2.8
window x -1.3..1.3 y -1.3..1.3
aspect equal
ticks x -1 1
ticks y -1 1
curve x = 0.40825*cos(t)+0.70711*sin(t), y = 0.40825*cos(t)-0.70711*sin(t) for t 0..2*pi
line 0,0 to 0.40825,0.40825 dashed
line 0,0 to 0.70711,-0.70711 dashed
label "$0.58$" at 0.27,0.13 right
label "$1$" at 0.3,-0.45 left
