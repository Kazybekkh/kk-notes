# LA 09: z = x^T S x for indefinite, S = [[1,0],[0,-1]]: a saddle, up along x and down along y.
size 2.0 2.0
window x -2.0..2.0 y -2.0..2.0 z -2.6..2.6
surface z = x^2-y^2 over x -1.3..1.3 y -1.3..1.3 mesh=16
point 0,0,0
