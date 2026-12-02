# PS 09: cross-entropy loss -ln q against the probability q given to the correct
# class; dots are the table values (0.01, 0.1, 0.5, 0.9, 0.99).
size 3.2 2.2
window x 0..1.12 y 0..5.0
axes none
arrow 0,0 to 1.1088,0
arrow 0,0 to 0,4.95
line 0.1,-0.10227 to 0.1,0
label "$0.1$" at 0.1,-0.16364 below
line 0.5,-0.10227 to 0.5,0
label "$0.5$" at 0.5,-0.16364 below
line 0.9,-0.10227 to 0.9,0
label "$0.9$" at 0.9,-0.16364 below
line -0.01575,1 to 0,1
label "$1$" at -0.0252,1 left
line -0.01575,2 to 0,2
label "$2$" at -0.0252,2 left
line -0.01575,3 to 0,3
label "$3$" at -0.0252,3 left
line -0.01575,4 to 0,4
label "$4$" at -0.0252,4 left
label "$q$" at 1.1088,0.15341 above
label "$-\ln q$" at 0.02835,4.95 right
curve y = -log(x) from 0.0075 to 1
point 0.01,4.60517
point 0.1,2.30259
point 0.5,0.69315
point 0.9,0.10536
point 0.99,0.01005
