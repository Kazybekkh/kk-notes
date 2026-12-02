# LA 07: why ad - bc is the area, for columns (3,1) and (1,2). Two shears, which keep area, turn the
# parallelogram into a rectangle with sides a = 3 and d - bc/a = 5/3, so the area is 3 x 5/3 = 5.
size 5.6 1.9
axes none
polygon 0.0,0 3,1 4,3 1,2 filled
arrow 0.0,0 to 3,1
arrow 0.0,0 to 1,2
label "start" at 1.8,-0.65 below
polygon 5.2,0 8.2,1 8.2,2.66667 5.2,1.66667 filled
arrow 5.2,0 to 8.2,1
arrow 5.2,0 to 5.2,1.66667
label "shear 1" at 7,-0.65 below
polygon 10.4,0 13.4,0 13.4,1.66667 10.4,1.66667 filled
arrow 10.4,0 to 13.4,0
arrow 10.4,0 to 10.4,1.66667
label "shear 2" at 12.2,-0.65 below
label "$5/3$" at 5.2,0.83 left
label "$3$" at 11.9,0 below
label "$5/3$" at 10.4,0.83 left
