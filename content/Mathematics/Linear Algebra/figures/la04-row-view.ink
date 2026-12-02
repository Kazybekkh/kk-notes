# LA 04: row view of x + 2y = 5 and 3x + 4y = 11. Each equation is a line; they cross at (1,2).
size 3.6 2.4
window x -1.2..6.9 y -0.8..4.4
aspect equal
ticks x 1 2 3
ticks y 1 2 4
curve y = (5-x)/2 from -1.1 to 4.4
curve y = (11-3*x)/4 from -1.1 to 4.2
point 1,2
label "$x+2y=5$" at 4.45,0.3 right
label "$3x+4y=11$" at 4.25,-0.4 right
label "$(1,2)$" at 1,2 right
